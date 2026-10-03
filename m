From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crossover: add x86_64-linux support (builds on #545022)
Date: Sat, 03 Oct 2026 05:14:12 +0000
Message-ID: <566996.rc4171805030@nixpkgs.nixlore.dev>
In-Reply-To: <566996.patch.6f1d70d86612@nixpkgs.nixlore.dev>
References: <566996@nixpkgs.nixlore.dev> <566996.patch.6f1d70d86612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566996#discussion_r4171805030
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crossover/package.nix b/pkgs/by-name/cr/crossover/package.nix
> @@ -1,73 +1,402 @@
> [...]
> +        # convention for this variable and upstream Wine's wrapper
> +        # (pkgs/applications/emulators/wine/base.nix).
> +        --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "${lib.concatStringsSep ":" gstPluginDirs32}"
> +      )
> +    '';
> +
> +    __structuredAttrs = true;
> +    strictDeps = true;

(Detail) And these are usually, right after `src` (in the darwin derivation as well).
