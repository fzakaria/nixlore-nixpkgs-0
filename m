From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flac: build from tarball; always enable man pages
Date: Wed, 27 Aug 2025 15:25:44 +0000
Message-ID: <437543.c3228672343@nixpkgs.nixlore.dev>
In-Reply-To: <437543@nixpkgs.nixlore.dev>
References: <437543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437543#issuecomment-3228672343
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Avoiding rebuilds makes sense, Pandoc is a heavy dependency, but @KSJ2000 previously also [had valid reasons to build from the repository](https://github.com/NixOS/nixpkgs/pull/381219#discussion_r1952131682). I think preventing the rebuilds is worth switching back to tarballs for, but I’m curious to know if anybody has concerns.
