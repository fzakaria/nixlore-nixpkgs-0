From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghc: fix loongarch64-linux build
Date: Tue, 01 Dec 2026 09:40:33 +0000
Message-ID: <591044.rc4752019068@nixpkgs.nixlore.dev>
In-Reply-To: <591044.patch.4249ee668be8@nixpkgs.nixlore.dev>
References: <591044@nixpkgs.nixlore.dev> <591044.patch.4249ee668be8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591044#discussion_r4752019068
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix

```suggestion
        (super.ghc.baseFlavour or null) == "quick"
```
