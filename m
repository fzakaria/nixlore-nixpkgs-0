From: "aliheidary1381" <aliheidary1381@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cantor: fix dependencies
Date: Sun, 16 Aug 2026 08:33:46 +0000
Message-ID: <544033.c5306552513@nixpkgs.nixlore.dev>
In-Reply-To: <544033@nixpkgs.nixlore.dev>
References: <544033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544033#issuecomment-5306552513
X-GitHub-Login: aliheidary1381
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like the build was resolving `libpcre2-8.so` from Julia's directory (bundled). `NIX_LDFLAGS` fixed it. `nixpkgs-review` passes successfully now.
