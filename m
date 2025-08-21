From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Fix `finalAttrs.doCheck` by explicitly setting doCheck to the conditional in mkDerivation
Date: Thu, 21 Aug 2025 17:58:26 +0000
Message-ID: <434550.c3211576173@nixpkgs.nixlore.dev>
In-Reply-To: <434550@nixpkgs.nixlore.dev>
References: <434550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434550#issuecomment-3211576173
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It can't be seen during eval so it would have to be a lint.

For the short term, is it worth documenting this somewhere? Perhaps in the Nixpkgs reference manual? If not, then I think this is good to merge!
