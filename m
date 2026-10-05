From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headroom: init at 0.42.0
Date: Mon, 05 Oct 2026 10:49:20 +0000
Message-ID: <569784.rc4183152617@nixpkgs.nixlore.dev>
In-Reply-To: <569784.patch.fe5bb9f9110f@nixpkgs.nixlore.dev>
References: <569784@nixpkgs.nixlore.dev> <569784.patch.fe5bb9f9110f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569784#discussion_r4183152617
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/headroom/package.nix b/pkgs/by-name/he/headroom/package.nix
> @@ -0,0 +1,326 @@
> [...]
> +    "test_readyz_keeps_pending_kompress_unloaded"
> +    "test_readyz_kompress_state_matrix"
> +    "test_readyz_never_calls_lazy_kompress_getters"
> +    "test_replayed_marker_is_not_rebooked_in_the_emitted_savings"
> +    "test_run_server_uses_selector_loop_on_windows"
> +    "test_runtime_start_lock_blocks_another_process"
> +    "test_sighup_on_launch_tool_reaps_the_proxy"
> +    "test_verbatim_read_never_cache_written_before_maturation"

Are those in one or some files? Then we could use disabledTestPaths instead
