From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue for zlib
Date: Mon, 16 Feb 2026 15:20:24 +0000
Message-ID: <490999.c3909046915@nixpkgs.nixlore.dev>
In-Reply-To: <490999@nixpkgs.nixlore.dev>
References: <490999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490999#issuecomment-3909046915
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upcoming 1.3.2 release will support a CMake-build system in addition to the handwritten `configure` script. Before we try to fudge it further I'd wait a bit and see if throwing `cmakeMinimal` at it solves our problems.
