From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-language-server: does not include hlint plugin
Date: Sun, 29 Mar 2026 15:28:24 +0000
Message-ID: <504690.c4150376796@nixpkgs.nixlore.dev>
In-Reply-To: <504690@nixpkgs.nixlore.dev>
References: <504690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504690#issuecomment-4150376796
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is sadly on purpose. As you can see in [this table](https://haskell-language-server.readthedocs.io/en/latest/support/plugin-support.html#current-plugin-support-tiers) and 
- this issue https://github.com/haskell/haskell-language-server/issues/4674

the HLS hlint plugin is not supported for ghc 9.10. If you are using e.g. HLS with ghc 9.12 the hlint plugin should work. If not that would in fact be a mistake on our side.
