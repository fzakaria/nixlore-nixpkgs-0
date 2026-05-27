From: "9p4" <9p4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steelix: No themes are packaged
Date: Wed, 27 May 2026 23:09:38 +0000
Message-ID: <523527.c4559423002@nixpkgs.nixlore.dev>
In-Reply-To: <523527@nixpkgs.nixlore.dev>
References: <523527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523527#issuecomment-4559423002
X-GitHub-Login: 9p4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before I forget, steel should also be included with the package.

```nix
helix =
  (prev.helix.override {
    helix-unwrapped = final.steelix;
  }).overrideAttrs
    (oldAttrs: {
      paths = oldAttrs.paths ++ [ final.steel ];
    });
```
