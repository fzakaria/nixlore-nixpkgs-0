From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] glitchtip: 6.2.0 -> 6.2.6
Date: Fri, 14 Aug 2026 04:02:14 +0000
Message-ID: <552485.rc3780974341@nixpkgs.nixlore.dev>
In-Reply-To: <552485.patch.4310d6ac325e@nixpkgs.nixlore.dev>
References: <552485@nixpkgs.nixlore.dev> <552485.patch.4310d6ac325e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552485#discussion_r3780974341
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-vpg/default.nix b/pkgs/development/python-modules/django-vpg/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +  rustPlatform,
> +}:
> +
> +buildPythonPackage (finalAttrs: {
> +  pname = "django-vpg";
> +  version = "0.4.0";
> +  pyproject = true;
> +

```suggestion
  __structuredAttrs = true;

```
