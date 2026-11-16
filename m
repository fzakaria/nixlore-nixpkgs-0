From: "Limosine" <Limosine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-tuwunel: 1.9.4 -> 2.0.0
Date: Mon, 16 Nov 2026 22:26:42 +0000
Message-ID: <587355.c6931254744@nixpkgs.nixlore.dev>
In-Reply-To: <587355@nixpkgs.nixlore.dev>
References: <587355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587355#issuecomment-6931254744
X-GitHub-Login: Limosine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The diff and upstream nix-related diff look fine. But the version number in the commit message and in the derivation should be equal, either "2.0.0" or "2.0.0-assets" in both.

Unfortunately the compiling fails on my x86_64 server either with a SIGSEGV or a "free(): invalid pointer" error.
