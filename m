From: "chadnorvell" <chadnorvell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Multiple packages are pinned to a vulnerable version of pnpm
Date: Wed, 01 Jul 2026 01:21:14 +0000
Message-ID: <536623.c4849382215@nixpkgs.nixlore.dev>
In-Reply-To: <536623@nixpkgs.nixlore.dev>
References: <536623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536623#issuecomment-4849382215
X-GitHub-Login: chadnorvell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LovesTha This approach worked for me:
```
  nixpkgs.overlays = [
    (final: _prev: {
      pnpm_10_29_2 = final.pnpm_10;
    })
  ];
```
