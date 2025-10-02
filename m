From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brave-sync: Add package brave-sync to nixpkgs.
Date: Thu, 02 Oct 2025 18:57:06 +0000
Message-ID: <448018.c3362556040@nixpkgs.nixlore.dev>
In-Reply-To: <448018@nixpkgs.nixlore.dev>
References: <448018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448018#issuecomment-3362556040
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and on the name choice: i'm not sure that `go-sync` is the intended package name. Repo names aren't a reliable source for package naming, plus Go, unlike Cargo or Zig, doesn't utilize a build manifest with metadata in it, and `brave/go-sync` seems to be just a Go rewrite of their JS-based `brave/sync`. And that one had `brave-sync` set as its name: https://github.com/brave/sync/blob/staging/package.json#L2, so i'd suggest using that instead of `go-sync`.

What's your opinion on that?
