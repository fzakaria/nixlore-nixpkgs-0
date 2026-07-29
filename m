From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] decoder: fix version, use hash
Date: Wed, 29 Jul 2026 12:08:57 +0000
Message-ID: <546917.rc3674038551@nixpkgs.nixlore.dev>
In-Reply-To: <546917.patch.08da3c69696b@nixpkgs.nixlore.dev>
References: <546917@nixpkgs.nixlore.dev> <546917.patch.08da3c69696b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546917#discussion_r3674038551
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/decoder/package.nix b/pkgs/by-name/de/decoder/package.nix
> @@ -8,13 +8,13 @@
>  
>  stdenv.mkDerivation {
>    pname = "decoder";
> -  version = "unstable-2021-11-20";
> +  version = "0.3-unstable-2021-11-19";

0.4 is actually the latest tag: https://github.com/PeterPawn/decoder/releases/tag/v0.4
