From: "nilathedragon" <nilathedragon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] high-tide: 0.1.7 -> 0.1.8
Date: Sun, 03 Aug 2025 23:29:16 +0000
Message-ID: <430741.c3148773342@nixpkgs.nixlore.dev>
In-Reply-To: <430741@nixpkgs.nixlore.dev>
References: <430741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430741#issuecomment-3148773342
X-GitHub-Login: nilathedragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to work for me using an override.

```
pkgs.python313Packages.tidalapi.overrideAttrs (prev: {
      version = "0.8.3";
      src = pkgs.fetchFromGitHub {
        owner = "EbbLabs";
        repo = "python-tidal";
        tag = "v0.8.3";
    hash = "sha256-D/fvlgISyIKCz1R80qaZJuyS5itAWJbONZ2p00WxbPw=";
      };
  });
```
