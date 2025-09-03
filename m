From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: add uutils-coreutils stdenv (rebased)
Date: Wed, 03 Sep 2025 16:12:18 +0000
Message-ID: <439351.r3181368665@nixpkgs.nixlore.dev>
In-Reply-To: <439351@nixpkgs.nixlore.dev>
References: <439351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439351#pullrequestreview-3181368665
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I still don't understand what the value of this to Nixpkgs is. Unlike existing alternative stdenvs, which use alternate libcs, compilers, etc — things that actually affect behaviour of build outputs — with this those outputs should presumably be the same as with the normal stdenv.  Why should we increase our patch burden and stdenv's maintenance cost for this?
