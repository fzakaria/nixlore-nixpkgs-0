From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clipcat: Fix build failing to find libgit2
Date: Mon, 09 Nov 2026 21:19:48 +0000
Message-ID: <585611.c6751749111@nixpkgs.nixlore.dev>
In-Reply-To: <585611@nixpkgs.nixlore.dev>
References: <585611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585611#issuecomment-6751749111
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  I have no idea why build process require libgit2, resulting binaries didn't depends on it

Usually happens if a crate provides like one API that uses it, and the final binary doesn't use it. So the linker never pulls it in.
