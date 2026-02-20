From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.spectacle: remove useless parentheses
Date: Fri, 20 Feb 2026 04:28:54 +0000
Message-ID: <491386.c3931574681@nixpkgs.nixlore.dev>
In-Reply-To: <491386@nixpkgs.nixlore.dev>
References: <491386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491386#issuecomment-3931574681
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
  kdePackages = prev.kdePackages.overrideScope (kde-final: kde-prev: {
    spectacle = kde-prev.spectacle.override {
      tesseractLanguages = [
        "deu" # German
        "eng" # English
        "equ" # Math / equation detection module
        "osd" # Orientation and script detection module
      ];
    };
  });
```
