From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.mkDerivation: convert any/all cabal files to unix nls
Date: Sun, 28 Sep 2025 14:49:03 +0000
Message-ID: <446922.c3343626516@nixpkgs.nixlore.dev>
In-Reply-To: <446922@nixpkgs.nixlore.dev>
References: <446922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446922#issuecomment-3343626516
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Funny you should say that… It may only be created in prePatch using `hpack`. I'm not sure if we want to be even more robust and ignore it if it doesn't exist at all? Though I think, in that case something weird would be going on.
