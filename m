From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert: openssl: use --cross-compile-prefix to skip strerror tests
Date: Thu, 20 Nov 2025 06:31:55 +0000
Message-ID: <463254.c3556144333@nixpkgs.nixlore.dev>
In-Reply-To: <463254@nixpkgs.nixlore.dev>
References: <463254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463254#issuecomment-3556144333
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because `CC` and all the other toolchain env vars are already prefixed by stdenv.
