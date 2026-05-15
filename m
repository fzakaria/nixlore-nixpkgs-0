From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad: Workaround for #515658
Date: Fri, 15 May 2026 20:32:20 +0000
Message-ID: <515763.rc3250838590@nixpkgs.nixlore.dev>
In-Reply-To: <515763.patch.7be0999a5016@nixpkgs.nixlore.dev>
References: <515763@nixpkgs.nixlore.dev> <515763.patch.7be0999a5016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515763#discussion_r3250838590
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kicad/default_lib_table_paths.patch b/pkgs/by-name/ki/kicad/default_lib_table_paths.patch
> @@ -0,0 +1,47 @@
> +Workaround for https://github.com/NixOS/nixpkgs/issues/515658.
> +
> +KICAD_LIBRARY_DATA is baked in at compile time and points at the kicad
> +base derivation, which on Nix does not contain the symbol or footprint
> +template tables (those ship in separate derivations).  When KiCad runs

Mind pointing me to those separate derivations? I can't seem to find them.
