From: "whitequark" <whitequark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glasgow: print error message in case of firmware mismatch
Date: Thu, 16 Jul 2026 20:04:18 +0000
Message-ID: <542691.rc3598561962@nixpkgs.nixlore.dev>
In-Reply-To: <542691.patch.3a707e29d60d@nixpkgs.nixlore.dev>
References: <542691@nixpkgs.nixlore.dev> <542691.patch.3a707e29d60d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542691#discussion_r3598561962
X-GitHub-Login: whitequark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glasgow/package.nix b/pkgs/by-name/gl/glasgow/package.nix

Please be aware Glasgow will soon start requiring ecppack and nextpnr-ecp5, for the upcoming revD devices. Parts of the infrastructure have been present for a while, but it's finally getting hooked up in https://github.com/GlasgowEmbedded/glasgow/pull/1181.
