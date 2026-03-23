From: "jqslr" <jqslr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blueprint-compiler: 0.18.0 -> 0.20.4
Date: Mon, 23 Mar 2026 18:18:07 +0000
Message-ID: <496793.c4112752320@nixpkgs.nixlore.dev>
In-Reply-To: <496793@nixpkgs.nixlore.dev>
References: <496793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496793#issuecomment-4112752320
X-GitHub-Login: jqslr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> aight just real quick how do i build the package using blueprint-compiler from this pr to check if it builds correctly with it, it does build with current nixpkgs-unstable

I did so using this Nix flake in which I updated blueprint-compiler and patched Gradia:
https://gist.github.com/jqslr/f8fa8f9a93b17d688f20a2b38f3085b5
And this patch:
https://gist.github.com/jqslr/83a5e03c81dc4ae03f612e7c1352e9bc
