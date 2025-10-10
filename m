From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: tinycc, cdimgtools, docutils and other packages using fetchFromRepoOrCz cannot download sources from the UK
Date: Fri, 10 Oct 2025 17:13:31 +0000
Message-ID: <444342.c3391298452@nixpkgs.nixlore.dev>
In-Reply-To: <444342@nixpkgs.nixlore.dev>
References: <444342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444342#issuecomment-3391298452
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, the LLVM documentation is no longer built during the Darwin stdenv bootstrap. It may be possible to use `fetchgit` in the future.
