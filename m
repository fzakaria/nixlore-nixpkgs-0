From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-language-server: Fix build
Date: Tue, 28 Oct 2025 10:27:29 +0000
Message-ID: <456151.c3455730886@nixpkgs.nixlore.dev>
In-Reply-To: <456151@nixpkgs.nixlore.dev>
References: <456151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456151#issuecomment-3455730886
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For GHC 9.4, HLS dropped support. I think we should just mark it as broken there.

We generally put an explicit deprecation error in the according -ghc-*.nix file. Sadly I can’t copy the one from 9.2 because that file is already gone. :laughing:
