From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] puyotools: init at 3.0.0-dev
Date: Thu, 26 Nov 2026 11:59:52 +0000
Message-ID: <587947.rc4708049923@nixpkgs.nixlore.dev>
In-Reply-To: <587947.patch.458edf138acb@nixpkgs.nixlore.dev>
References: <587947@nixpkgs.nixlore.dev> <587947.patch.458edf138acb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587947#discussion_r4708049923
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/puyotools/package.nix b/pkgs/by-name/pu/puyotools/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "nickworonekin";
> +    repo = "puyotools";
> +    tag = finalAttrs.version;
> +    hash = "sha256-4V0g7ccFpemr1XUl5x95wrw6evpCBrlwX/y+VdMYP+I=";
> +  };
> +
> +  doCheck = false;

This defaults to false here, and upstream has no tests currently.
