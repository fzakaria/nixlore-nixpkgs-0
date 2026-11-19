From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ov-cli: init at 0.5.3
Date: Thu, 19 Nov 2026 05:35:02 +0000
Message-ID: <584587.rc4624744088@nixpkgs.nixlore.dev>
In-Reply-To: <584587.rc4537607375@nixpkgs.nixlore.dev>
References: <584587@nixpkgs.nixlore.dev> <584587.rc4537607375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584587#discussion_r4624744088
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ov/ov-cli/package.nix b/pkgs/by-name/ov/ov-cli/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    "commands::filesystem::tests::ls_table_output_renders_original_iso_modtime_in_local_timezone"
> +    "commands::filesystem::tests::tree_table_output_renders_indented_tree"
> +    "commands::search::tests::grep_table_output_renders_match_cards"
> +    "commands::search::tests::search_output_preserves_content_profile_and_retrieval_failures"
> +    "commands::search::tests::search_result_cards_render_categorized_find_response"
> +    "commands::search::tests::search_result_cards_render_ranked_scannable_rows"
> +    "config_wizard::wizard::tests::live_region_keeps_largest_input_rows_until_clear"
> +  ];

It doesn't seem like `crossterm::terminal::size()` respects any environment variable.
