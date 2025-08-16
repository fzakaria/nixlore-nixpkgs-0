From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-tui: init at 0.6.0
Date: Sat, 16 Aug 2025 12:10:13 +0000
Message-ID: <434081.rc2280397722@nixpkgs.nixlore.dev>
In-Reply-To: <434081.patch.342d1b05d683@nixpkgs.nixlore.dev>
References: <434081@nixpkgs.nixlore.dev> <434081.patch.342d1b05d683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434081#discussion_r2280397722
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/radicle-tui/package.nix b/pkgs/by-name/ra/radicle-tui/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +    "--skip=commands::tui_patch::review::test::hunk_can_be_selected"
> +    "--skip=commands::tui_patch::review::test::hunks_are_rejected_by_default"
> +    "--skip=commands::tui_patch::review::test::multiple_files_single_hunk_can_be_accepted"
> +    "--skip=commands::tui_patch::review::test::single_file_multiple_hunks_only_last_can_be_accepted"
> +    "--skip=commands::tui_patch::review::test::single_file_single_hunk_can_be_accepted"
> +  ];
> +
> +  nativeBuildInputs = [ makeWrapper ];

```suggestion
  nativeBuildInputs = [ makeBinaryWrapper ];
```

According to the [nixpkgs manual](https://nixos.org/manual/nixpkgs/unstable/#fun-makeWrapper) `makeBinaryWrapper` is usually preferred.
