From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-sbx: 0.39.0 -> 0.42.0
Date: Mon, 07 Sep 2026 19:47:44 +0000
Message-ID: <561002.rc3952292040@nixpkgs.nixlore.dev>
In-Reply-To: <561002.patch.91ce19235ae9@nixpkgs.nixlore.dev>
References: <561002@nixpkgs.nixlore.dev> <561002.patch.91ce19235ae9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561002#discussion_r3952292040
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/docker-sbx/package.nix b/pkgs/by-name/do/docker-sbx/package.nix
> @@ -17,7 +17,7 @@ let
>    hashes = {
>      "x86_64-linux" = "sha256-LsRbx5OMIML0Bv6MxyKUrVqVS9wEdgFIS4m/GhCDEdQ=";
>      "aarch64-linux" = "sha256-OcRwpfXgmRscI1iVLiqzKnsDCb+lesYra7xktGbQLBc=";

You need to update the hashes on the other architectures. The update script should do that.
