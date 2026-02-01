From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] treewide: move NIX_LDFLAGS into env for structuredAttrs (l-o)
Date: Sun, 01 Feb 2026 22:05:44 +0000
Message-ID: <486055.rc2752031162@nixpkgs.nixlore.dev>
In-Reply-To: <486055.rc2752026700@nixpkgs.nixlore.dev>
References: <486055@nixpkgs.nixlore.dev> <486055.rc2752026700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486055#discussion_r2752031162
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/fpc/lazarus.nix b/pkgs/development/compilers/fpc/lazarus.nix

Yeah, I (also )forgot to run nixfmt before making the PR, hopefully no more eval complaints now.
I had fixed this by putting `LCL_PLATFORM` into a let binding though.
