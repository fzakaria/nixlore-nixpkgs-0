From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsigsegv: disable stackoverflow tests on x86_64-darwin
Date: Mon, 15 Sep 2025 18:46:19 +0000
Message-ID: <442969.rc2349827779@nixpkgs.nixlore.dev>
In-Reply-To: <442969.rc2347658132@nixpkgs.nixlore.dev>
References: <442969@nixpkgs.nixlore.dev> <442969.rc2347658132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442969#discussion_r2349827779
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libsigsegv/package.nix b/pkgs/by-name/li/libsigsegv/package.nix

> I see, so it's something we can only detect at build time.

Yes, that would be my understanding of how Nixpkgs runs on Rosetta (i.e. it's the entire x86_64-darwin Nixpkgs as if it were running on an actual x86_64), and how Hydra can populate the x86_64 binary cache from M* machines, since as far as I know you cannot do that via cross compiling.
