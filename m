From: "tahuffman1s" <tahuffman1s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] durdraw: init at 0.30.1
Date: Wed, 07 Oct 2026 15:39:24 +0000
Message-ID: <566366.rc4208846223@nixpkgs.nixlore.dev>
In-Reply-To: <566366.rc4208537776@nixpkgs.nixlore.dev>
References: <566366@nixpkgs.nixlore.dev> <566366.rc4208537776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566366#discussion_r4208846223
X-GitHub-Login: tahuffman1s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/durdraw/package.nix b/pkgs/by-name/du/durdraw/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +  lib,
> +  stdenv,
> +  python3Packages,
> +  fetchFromGitHub,
> +  ansilove,
> +  fastfetch,
> +  tzdata,
> +  withGifExport ? true,

Ah, I had integrated the optional gif export the other person had from that link you sent me, when I removed it and made it mandatory I guess I forgot to scrub that. I have scrubbed this now.
