From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bruno: 3.1.1 -> 3.1.3
Date: Tue, 24 Feb 2026 09:10:14 +0000
Message-ID: <493448.c3950220088@nixpkgs.nixlore.dev>
In-Reply-To: <493448@nixpkgs.nixlore.dev>
References: <493448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493448#issuecomment-3950220088
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't easily test on darwin for the `bruno-cli` failure, but since the error message contains canvas, maybe porting [this canvas fix](https://github.com/NixOS/nixpkgs/blob/99333409e7d50ce9b6a46cfab453f18bf54f9bda/pkgs/by-name/br/bruno/package.nix#L89-L98) would fix it, can someone try that please?
