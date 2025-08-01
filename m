From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] ghc: 9.8.4 -> 9.10.3; Stackage LTS: 23.27 -> 24.9
Date: Fri, 01 Aug 2025 09:57:14 +0000
Message-ID: <429810.c3143966901@nixpkgs.nixlore.dev>
In-Reply-To: <429810@nixpkgs.nixlore.dev>
References: <429810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429810#issuecomment-3143966901
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Regressions due to QuickCheck ≥ 2.15

(so far)

  - [x] https://github.com/haskell/fgl/issues/115
  - [ ] https://github.com/raehik/binrep/issues/14
  - [x] https://github.com/typeclasses/chell/issues/5
    - [x] → system-filepath, https://github.com/NixOS/nixpkgs/pull/429810/commits/4fd88c333935d715b6a6823654885839ba99369d
  - [x] selective
  - [ ] bytestring-handle
  - [x] filepath-bytestring
  - [ ] compdata
  - [x] data-clist
 …
