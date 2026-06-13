From: "returntoreality" <returntoreality@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.beets-filetote: 1.1.1 -> 1.3.5, add returntoreality as maintainer
Date: Sat, 13 Jun 2026 18:51:50 +0000
Message-ID: <530492.rc3408431398@nixpkgs.nixlore.dev>
In-Reply-To: <530492.rc3401734769@nixpkgs.nixlore.dev>
References: <530492@nixpkgs.nixlore.dev> <530492.rc3401734769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530492#discussion_r3408431398
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beets-filetote/default.nix b/pkgs/development/python-modules/beets-filetote/default.nix
> @@ -22,18 +22,19 @@
> [...]
>      tag = "v${version}";
> -    hash = "sha256-NsYBsP60SiCfQ63C4WMkshyreFqOSmx3LP5Gwq6ECF0=";
> +    hash = "sha256-qMHjcBrXkVG7U5a1E0yRwNgmg7XinRnK3gnV7jAZLTk=";
>    };
> 
>    postPatch = ''
>      substituteInPlace pyproject.toml --replace-fail "poetry-core<2.0.0" "poetry-core"
> +    rm beetsplug/__init__.py

done
