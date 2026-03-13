From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: replace container activation scripts
Date: Fri, 13 Mar 2026 14:57:35 +0000
Message-ID: <499313.c4055782536@nixpkgs.nixlore.dev>
In-Reply-To: <499313@nixpkgs.nixlore.dev>
References: <499313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499313#issuecomment-4055782536
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you build new images when testing? The incus files are only used in nixos/release for creating the base images.

I wrote an ad-hoc container test that imports the images from `release.nix`, so AFAICT, that builds the new images.
Then I launched the image and did some inspection inside and ran nixos-rebuild.

I could commit these if you think it's useful.
