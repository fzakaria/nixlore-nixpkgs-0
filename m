From: "0xgsvs" <0xgsvs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anchor: 0.31.1 -> 1.0.0
Date: Sat, 11 Apr 2026 10:15:29 +0000
Message-ID: <506378.rc3067881536@nixpkgs.nixlore.dev>
In-Reply-To: <506378.rc3067796486@nixpkgs.nixlore.dev>
References: <506378@nixpkgs.nixlore.dev> <506378.rc3067796486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506378#discussion_r3067881536
X-GitHub-Login: 0xgsvs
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

done.
should I rebase or is it ok?
