From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ropr: init at 0.2.26-unstable-2025-07-20
Date: Mon, 21 Jul 2025 02:51:22 +0000
Message-ID: <426551.rc2218096058@nixpkgs.nixlore.dev>
In-Reply-To: <426551.rc2217850880@nixpkgs.nixlore.dev>
References: <426551@nixpkgs.nixlore.dev> <426551.rc2217850880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426551#discussion_r2218096058
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/ropr/package.nix b/pkgs/by-name/ro/ropr/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-4YEriANTAt1dx9bXhlHFN+kNLde+8BLocuhXdFG24xo=";
> +
> +  meta = {
> +    description = "Multithreaded ROP gadget finder for x86(_64)";
> +    homepage = "https://github.com/Ben-Lichtman/ropr";
> +    license = lib.licenses.mit; # dual MIT and asl20

TIL, thanks for the suggestion.
