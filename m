From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydivsufsort: init at 0.0.20
Date: Mon, 02 Feb 2026 19:04:35 +0000
Message-ID: <482895.rc2755814249@nixpkgs.nixlore.dev>
In-Reply-To: <482895.patch.ab6e76f3944a@nixpkgs.nixlore.dev>
References: <482895@nixpkgs.nixlore.dev> <482895.patch.ab6e76f3944a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482895#discussion_r2755814249
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydivsufsort/default.nix b/pkgs/development/python-modules/pydivsufsort/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  pname = "pydivsufsort";
> +  version = "0.0.20";
> +
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    inherit (finalAttrs) pname version;
> +    hash = "sha256-aFpXkfrl4gDOi3pOXVFbYVP/3nF1MxvQ34GkIRCK1N8=";

~~Use `buildFromGitHub` please~~

UPDATE: Nevermind, I see that upstream is lacking tags. Could you add a comment to that effect?
