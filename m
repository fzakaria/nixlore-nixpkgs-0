From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] ghc: 9.8.4 -> 9.10.3; Stackage LTS: 23.27 -> 24.9
Date: Sun, 03 Aug 2025 11:50:33 +0000
Message-ID: <429810.c3148369730@nixpkgs.nixlore.dev>
In-Reply-To: <429810@nixpkgs.nixlore.dev>
References: <429810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429810#issuecomment-3148369730
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Regressions due to data-default(-class)

- [ ] comma-and
- [x] We need to assume the data-default-instances packages are broken now: <https://hackage.haskell.org/package/data-default-0.8.0.1/changelog#0800----2024-10-23>.
  - [x] ~~data-default-instances-case-insensitive~~
  - [x] ~~data-default-instances-dlist~~
  - [x] ~~data-default-instances-old-locale~~
  - [x] ~~data-default-instances-vector~~
  - [x] …
- [ ] aeson-generic-default
- [x] dotenv: https://github.com/NixOS/nixpkgs/pull/431732

…
