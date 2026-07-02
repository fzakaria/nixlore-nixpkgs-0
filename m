From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tack: init at 1.0.0; init module
Date: Thu, 02 Jul 2026 12:46:46 +0000
Message-ID: <533815.rc3513098615@nixpkgs.nixlore.dev>
In-Reply-To: <533815.rc3507295894@nixpkgs.nixlore.dev>
References: <533815@nixpkgs.nixlore.dev> <533815.rc3507295894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533815#discussion_r3513098615
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tack/package.nix b/pkgs/by-name/ta/tack/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  rustPlatform,
> +  fetchFromGitHub,
> +  useWildLinker,
> +  nix-update-script,
> +}:
> +let
> +  # wild is only used on Linux tier-1 arches.
> +  hasWild =

No. Wild is available on Linux and Darwin but can only target the former.

https://github.com/NixOS/nixpkgs/blob/c00644f728f9d5669d3bed8ec07e583bba2b9b06/pkgs/by-name/wi/wild-unwrapped/package.nix#L62-L63
