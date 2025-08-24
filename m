From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex: 0.22.0 -> 0.23.0
Date: Sun, 24 Aug 2025 18:08:42 +0000
Message-ID: <435576.rc2296756497@nixpkgs.nixlore.dev>
In-Reply-To: <435576.rc2296605204@nixpkgs.nixlore.dev>
References: <435576@nixpkgs.nixlore.dev> <435576.rc2296605204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435576#discussion_r2296756497
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
> @@ -69,6 +69,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      "--skip=diff_render::tests::ui_snapshot_update_details_with_rename"
>      # Attempted to creat a NULL object
>      "--skip=test_apply_patch_tool"
> +    "--skip=overrides_turn_context_but_keeps_cached_prefix_and_key_constant"
> +    "--skip=per_turn_overrides_keep_cached_prefix_and_key_constant"

In the logs you posted as a result of nixpkgs-review the failures aren't related to failing tests. So I'd just remove these. I can do a nixpkgs-review afterwards to prove that it works.
