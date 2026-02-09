From: "Sean1708" <Sean1708@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: julia: CairoMakie can't be successfully installed with nix-packaged julia on linux.
Date: Mon, 09 Feb 2026 19:03:01 +0000
Message-ID: <488756.c3873390951@nixpkgs.nixlore.dev>
In-Reply-To: <488756@nixpkgs.nixlore.dev>
References: <488756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488756#issuecomment-3873390951
X-GitHub-Login: Sean1708
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, `precompile = false` doesn't help, it just moves the problem to the actual build (unsurprisingly).
