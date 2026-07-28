From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] semcode: init at 0.1.1
Date: Tue, 28 Jul 2026 14:16:54 +0000
Message-ID: <543230.rc3666291513@nixpkgs.nixlore.dev>
In-Reply-To: <543230.patch.690ba546c221@nixpkgs.nixlore.dev>
References: <543230@nixpkgs.nixlore.dev> <543230.patch.690ba546c221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543230#discussion_r3666291513
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/semcode/package.nix b/pkgs/by-name/se/semcode/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +    "--skip=git::tests::test_get_current_branch"
> +    "--skip=git::tests::test_list_branches_local"
> +    "--skip=git::tests::test_list_branches_with_remote"
> +    "--skip=git::tests::test_resolve_branch_head"
> +    "--skip=git::tests::test_resolve_branch_main"
> +  ];
> +
> +  __structuredAttrs = true;

Move below `version = ` please.
