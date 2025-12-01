From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cachix: move to `by-name`, build without docs
Date: Mon, 01 Dec 2025 20:13:09 +0000
Message-ID: <466253.c3598650434@nixpkgs.nixlore.dev>
In-Reply-To: <466253@nixpkgs.nixlore.dev>
References: <466253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466253#issuecomment-3598650434
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternative proposal: what if I set `pkgs.cachix` a `symlinkJoin` with a single path (Cachix itself)? Maybe we could use it in Haskell internals instead of `justStaticExecutables`
