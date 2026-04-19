From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-llvm: init at unstable-2025-11-14
Date: Sun, 19 Apr 2026 13:10:03 +0000
Message-ID: <470035.rc3106872880@nixpkgs.nixlore.dev>
In-Reply-To: <470035.patch.c29a1d038941@nixpkgs.nixlore.dev>
References: <470035@nixpkgs.nixlore.dev> <470035.patch.c29a1d038941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470035#discussion_r3106872880
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-llvm/unwrapped.nix b/pkgs/by-name/in/intel-llvm/unwrapped.nix
> @@ -0,0 +1,325 @@
> [...]
> +    # This is for easily referencing version-compatible LLVM libraries
> +    # and tools that aren't built in this derivation,
> +    # as well as nix tooling, such as the stdenv.
> +    baseLlvm = llvmPackages_22;
> +
> +    inherit llvmMajorVersion;
> +
> +    updateScript = nix-update-script { };

FYI, this does nothing, see:

- https://github.com/NixOS/nixpkgs/pull/502056
