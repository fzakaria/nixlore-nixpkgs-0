From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon: 4.6.6 -> 4.6.7
Date: Wed, 02 Sep 2026 08:05:40 +0000
Message-ID: <558824.rc3912021886@nixpkgs.nixlore.dev>
In-Reply-To: <558824.patch.dac363921aca@nixpkgs.nixlore.dev>
References: <558824@nixpkgs.nixlore.dev> <558824.patch.dac363921aca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558824#discussion_r3912021886
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mastodon/source.nix b/pkgs/by-name/ma/mastodon/source.nix
> @@ -6,14 +6,14 @@
> [...]
>      owner = "mastodon";
>      repo = "mastodon";
>      rev = "v${version}";
> -    hash = "sha256-V/mhT11IJ60kT7Q1dP17XOEUIVGNuJoitseDBX1sbjI=";
> +    hash = "sha256-gSJXe4/uRYYKQTmjMirD2uFA7ymRl2LQP6VHt8nBD9k=";
>      passthru = {
>        inherit version;
>        yarnHash = "sha256-VlOG91ZuO+1UXTbtwIrYUbqHjmSfPSfLhrf4TxCJqJ0=";

oh yeah, the patch must be removed. I only tested this on stable and thought that was due to our backporting there.
