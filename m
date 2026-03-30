From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.aria2p (darwin)
Date: Mon, 30 Mar 2026 10:10:06 +0000
Message-ID: <503595.c4153833740@nixpkgs.nixlore.dev>
In-Reply-To: <503595@nixpkgs.nixlore.dev>
References: <503595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503595#issuecomment-4153833740
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that is expected since darwin is `badPlatform` for `aria2p`. (#419979)
Although I do not have Mac either, I cannot test it.
 
https://ryantm.github.io/nixpkgs/stdenv/meta/#var-meta-badPlatforms

> Hydra will never create prebuilt binaries for these platform types, even if they are in [meta.platforms](https://ryantm.github.io/nixpkgs/stdenv/meta/#var-meta-platforms).
