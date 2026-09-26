From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gitMinimal: add rust support
Date: Sat, 26 Sep 2026 19:39:00 +0000
Message-ID: <566516.c5849266902@nixpkgs.nixlore.dev>
In-Reply-To: <566516@nixpkgs.nixlore.dev>
References: <566516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566516#issuecomment-5849266902
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Redesign cargo-auditable so it doesn't depend on gitMinimal. 

This isn't really an option since it isn't really `cargo-auditable` that requires it, but rather fetch-cargo-vendor that does. I guess it is possible to make a "bootstrap" configuration hook that doesn't use git, but that is pretty fragile.
