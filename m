From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra-gamecube-loader: init at 0-unstable
Date: Wed, 24 Jun 2026 23:55:38 +0000
Message-ID: <459082.rc3471007065@nixpkgs.nixlore.dev>
In-Reply-To: <459082.rc3470989526@nixpkgs.nixlore.dev>
References: <459082@nixpkgs.nixlore.dev> <459082.rc3470989526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459082#discussion_r3471007065
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/extensions/ghidra-gamecube-loader/default.nix b/pkgs/tools/security/ghidra/extensions/ghidra-gamecube-loader/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  gradle,
> +  ghidra,
> +  buildGhidraExtension,
> +}:
> +buildGhidraExtension (finalAttrs: {
> +  pname = "ghidra-gamecube-loader";
> +  version = "0-unstable";

The upstream stable version wasn't compatible with the Ghidra version that was in Nixpkgs at the time this PR was made, this was intentional. This PR is now over 6 months old, I'll have to pick it back up and see what we can do.
