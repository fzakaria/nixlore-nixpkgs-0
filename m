From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aravis: configure updateScript for stable releases
Date: Mon, 12 Oct 2026 22:26:03 +0000
Message-ID: <573386.rc4252867804@nixpkgs.nixlore.dev>
In-Reply-To: <573386.patch.75ed36f236ba@nixpkgs.nixlore.dev>
References: <573386@nixpkgs.nixlore.dev> <573386.patch.75ed36f236ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573386#discussion_r4252867804
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/aravis/package.nix b/pkgs/by-name/ar/aravis/package.nix
> @@ -21,6 +21,9 @@
>  
>    enablePacketSocket ? true,
>    enableFastHeartbeat ? false,
> +
> +  # TODO remove when 0.9.x becomes the stable release

Actually, there's some value in having a bare nix-update-script defined on a derivation: then one can bump it locally using maintainers script instead of waiting for the bot to bump it.
