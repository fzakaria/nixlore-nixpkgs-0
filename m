From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soloist: init at 1.3.9
Date: Sun, 11 Oct 2026 00:02:57 +0000
Message-ID: <565860.rc4239659597@nixpkgs.nixlore.dev>
In-Reply-To: <565860.patch.ba6cfd01a05b@nixpkgs.nixlore.dev>
References: <565860@nixpkgs.nixlore.dev> <565860.patch.ba6cfd01a05b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565860#discussion_r4239659597
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/soloist/package.nix b/pkgs/by-name/so/soloist/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +let
> +  sources = {
> +    x86_64-linux = fetchurl {
> +      url = "https://soloist-builds.spotifycdn.com/soloist_release_x86_64.tar.gz";
> +      hash = "sha256-Zpt17BjwF/O7tXP5qltJ9mrvzQJQSteM5dR43pbPE8M=";
> +    };
> +    aarch64-linux = fetchurl {
> +      url = "https://soloist-builds.spotifycdn.com/soloist_release_arm64.tar.gz";

Those are not versioned, so we must proxy them through web.archive.org
