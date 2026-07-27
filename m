From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_sfcgal,python3Packages.pysfcgal:_2.2.0_?= =?utf-8?q?=E2=86=92_2.3.0?=
Date: Mon, 27 Jul 2026 11:31:04 +0000
Message-ID: <533665.rc3656674204@nixpkgs.nixlore.dev>
In-Reply-To: <533665.rc3641726021@nixpkgs.nixlore.dev>
References: <533665@nixpkgs.nixlore.dev> <533665.rc3641726021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533665#discussion_r3656674204
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysfcgal/default.nix b/pkgs/development/python-modules/pysfcgal/default.nix
> @@ -13,16 +14,29 @@
> [...]
> -    hash = "sha256-/G6yC7u2CYM7D9xO2IOB8+AjWc4ErzTIdvHmwGRxXBc=";
> +    hash = "sha256-43+AFnXL5fTmLJBlkJrBC87xY5WRYwwwNJgRGfQqB3Y=";
>    };
>  
> +  patches = [
> +    # Fix test_boundary, https://gitlab.com/sfcgal/pysfcgal/-/merge_requests/246
> +    (fetchpatch {
> +      url = "https://gitlab.com/sfcgal/pysfcgal/-/commit/ac0f26a6860e329519ab3a1035fc5c9bc65020e4.patch";

There was no downtime...
