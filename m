From: "TerrorJack" <TerrorJack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: envoy
Date: Sat, 11 Oct 2025 20:12:40 +0000
Message-ID: <438433.c3393632163@nixpkgs.nixlore.dev>
In-Reply-To: <438433@nixpkgs.nixlore.dev>
References: <438433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438433#issuecomment-3393632163
X-GitHub-Login: TerrorJack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still broken:

```
error: hash mismatch in fixed-output derivation '/nix/store/d3y6kxkylc1y5ysi3nap5x8w34dm9dbg-envoy-1.35.2-deps.tar.gz.drv':
         specified: sha256-xBSSDxvp6VjZt+Fc62/eP5Z2WWfpkAGl1Z+PupyDpg4=
            got:    sha256-vn1xXUamoi1VaybofXout+2IZYWx5PGd/6KAuGOEo44=
error: 1 dependencies of derivation '/nix/store/1f38qhw78k14wkr55aynm9h4k8xby5p1-envoy-1.35.2.drv' failed to build
```
