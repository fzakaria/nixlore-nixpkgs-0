From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam: allow configuration of bitness of loaded extest
Date: Mon, 02 Nov 2026 21:02:09 +0000
Message-ID: <520162.c6588366715@nixpkgs.nixlore.dev>
In-Reply-To: <520162@nixpkgs.nixlore.dev>
References: <520162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520162#issuecomment-6588366715
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anyway, to go back to the change, given Steam is either 32-bit or 64-bit now, never both, I think it makes more sense to just expose `steam.extest.package` or whatever, which would be set to either `pkgsi686Linux.extest` or `pkgs.extest`, and then we can simply flip the default later.
