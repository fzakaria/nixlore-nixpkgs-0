From: "abkein" <abkein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] veusz: fix runtime
Date: Thu, 12 Nov 2026 06:12:06 +0000
Message-ID: <586342.rc4546945342@nixpkgs.nixlore.dev>
In-Reply-To: <586342.rc4542345420@nixpkgs.nixlore.dev>
References: <586342@nixpkgs.nixlore.dev> <586342.rc4542345420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586342#discussion_r4546945342
X-GitHub-Login: abkein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyemf3/default.nix b/pkgs/development/python-modules/pyemf3/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +  pname = "pyemf3";
> +  version = "3.3";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "jeremysanders";
> +    repo = finalAttrs.pname;
> +    rev = "v${finalAttrs.version}";

+
