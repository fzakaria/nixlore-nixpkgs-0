From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anchor: 0.31.1 -> 1.0.0
Date: Sat, 11 Apr 2026 08:34:33 +0000
Message-ID: <506378.rc3067796486@nixpkgs.nixlore.dev>
In-Reply-To: <506378.patch.8edb50ea73b3@nixpkgs.nixlore.dev>
References: <506378@nixpkgs.nixlore.dev> <506378.patch.8edb50ea73b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506378#discussion_r3067796486
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anchor/package.nix b/pkgs/by-name/an/anchor/package.nix
> @@ -6,17 +6,29 @@
> [...]
> +  # Only build the anchor-cli package
> +  cargoBuildFlags = [
> +    "-p"
> +    "anchor-cli"
> +  ];
> +
> +  # Only run tests for anchor-cli
> +  cargoTestFlags = [

since other test as skipped now, checkFlags can be removed
