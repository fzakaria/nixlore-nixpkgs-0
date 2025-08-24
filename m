From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex: 0.22.0 -> 0.23.0
Date: Sun, 24 Aug 2025 18:12:57 +0000
Message-ID: <435576.rc2296757687@nixpkgs.nixlore.dev>
In-Reply-To: <435576.rc2296605204@nixpkgs.nixlore.dev>
References: <435576@nixpkgs.nixlore.dev> <435576.rc2296605204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435576#discussion_r2296757687
X-GitHub-Login: delafthi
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

Yes, I know. Another issue I have with cross-compiling; I'm not sure what the issue is. This also makes it harder for me to find out which tests are darwin specific. Currently, I'm checking the code to find out which tests are only run in darwin.
