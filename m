From: "proux01" <proux01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.mkCoqDerivation: add support for release.<version>.hash
Date: Wed, 03 Sep 2025 07:19:56 +0000
Message-ID: <436779.c3247997486@nixpkgs.nixlore.dev>
In-Reply-To: <436779@nixpkgs.nixlore.dev>
References: <436779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436779#issuecomment-3247997486
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> raise deprecation warning if `release.<version>.sha256` is used, or `builtins.fetchTarball` is used (rocq-community/coq-nix-toolbox CI uses this to build coq and rocq-core master without pining to a specific commit with hash.

Note that this is a fundamental feature of the toolbox, it cannot be deprecated without a proper replacement.
