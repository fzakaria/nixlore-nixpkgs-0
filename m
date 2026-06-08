From: "dav-wolff" <dav-wolff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yamtrack: init at 0.26.3; nixos/yamtrack: init module; package dependencies
Date: Mon, 08 Jun 2026 13:21:15 +0000
Message-ID: <501051.rc3373507595@nixpkgs.nixlore.dev>
In-Reply-To: <501051.rc3362469759@nixpkgs.nixlore.dev>
References: <501051@nixpkgs.nixlore.dev> <501051.rc3362469759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501051#discussion_r3373507595
X-GitHub-Login: dav-wolff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-decorator-include/default.nix b/pkgs/development/python-modules/django-decorator-include/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +}:
> +buildPythonPackage (finalAttrs: {
> +  pname = "django-decorator-include";
> +  version = "3.3";
> +  src = fetchFromGitHub {
> +    owner = "twidi";
> +    repo = "django-decorator-include";
> +    tag = "${finalAttrs.version}";

Right. I think I'm too used to writing `"v${finalAttrs.version}"`.
