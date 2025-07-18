From: "alexandru0-dev" <alexandru0-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aerospace: 0.18.5-Beta -> 0.19.2-Beta
Date: Fri, 18 Jul 2025 12:29:09 +0000
Message-ID: <426361.c3089330836@nixpkgs.nixlore.dev>
In-Reply-To: <426361@nixpkgs.nixlore.dev>
References: <426361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426361#issuecomment-3089330836
X-GitHub-Login: alexandru0-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for the ones who don't want to wait pls use this override
```nix
pkgs.aerospace.overrideAttrs (oldAttrs: finalAttrs: {
  version = "0.19.1-Beta";
  src = pkgs.fetchzip {
    url = "https://github.com/nikitabobko/AeroSpace/releases/download/v${finalAttrs.version}/AeroSpace-v${finalAttrs.version}.zip";
    sha256 = "sha256-9BR3dFqO1X35uyNcT5vgME0HqeHW/yo9qRIGZs2bvuA=";
  };
})
```
