From: "aliheidary1381" <aliheidary1381@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cantor: fix dependencies
Date: Thu, 27 Aug 2026 23:11:15 +0000
Message-ID: <544033.c5446310423@nixpkgs.nixlore.dev>
In-Reply-To: <544033@nixpkgs.nixlore.dev>
References: <544033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544033#issuecomment-5446310423
X-GitHub-Login: aliheidary1381
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@K900  Hope this fixes it. `cantor_juliaserver` is now explicitly guided by `patchelf --add-rpath` to use `pkgs.pcre2` instead of searching in the bundled julia. nixpkgs-review and ldd confirms that.
