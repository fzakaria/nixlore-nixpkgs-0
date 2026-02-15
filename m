From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graalvmPackages.graalvm-ce: use pkgsStatic.zlib
Date: Sun, 15 Feb 2026 11:48:58 +0000
Message-ID: <490632.c3904286091@nixpkgs.nixlore.dev>
In-Reply-To: <490632@nixpkgs.nixlore.dev>
References: <490632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490632#issuecomment-3904286091
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems risky since `pkgsStatic.zlib` relies on musl so we are now potentially mixing different `libc`s.
