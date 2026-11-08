From: "Gordon01" <Gordon01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] release: stop building for `x86_64-darwin`
Date: Sun, 08 Nov 2026 20:01:54 +0000
Message-ID: <493096.c6726404567@nixpkgs.nixlore.dev>
In-Reply-To: <493096@nixpkgs.nixlore.dev>
References: <493096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493096#issuecomment-6726404567
X-GitHub-Login: Gordon01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't find a relevant issue about dropping `x86_64-darwin` so I write here.

I'm a new to Nix on macOS and I found a confusing leftover: `platforms = [ "aarch64-darwin" ];` which is currently identical to `lib.platforms.darwin`. I believe most occurrences of `[ "aarch64-darwin" ]` should be replaced by `lib.platforms.darwin`.

@emilazy what do you think?
