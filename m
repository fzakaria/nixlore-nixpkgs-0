From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.gensim: fix build with python 3.14
Date: Tue, 14 Jul 2026 15:54:39 +0000
Message-ID: <541782.rc3580559688@nixpkgs.nixlore.dev>
In-Reply-To: <541782.patch.fcbfba63a629@nixpkgs.nixlore.dev>
References: <541782@nixpkgs.nixlore.dev> <541782.patch.fcbfba63a629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541782#discussion_r3580559688
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gensim/default.nix b/pkgs/development/python-modules/gensim/default.nix

add `__structuredAttrs = true;`
