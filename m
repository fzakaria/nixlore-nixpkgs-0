From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314: build with JIT support
Date: Sun, 30 Nov 2025 17:47:19 +0000
Message-ID: <446749.c3592948315@nixpkgs.nixlore.dev>
In-Reply-To: <446749@nixpkgs.nixlore.dev>
References: <446749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446749#issuecomment-3592948315
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are no special builds for JIT packages. The JIT only covers the Python runtime and any pure Python code. When the Python interpreter is built with JIT support, it's a matter of having an environment variable set to opt-in into JIT runtime (this covers user code and any installed packages). By default, there are no real differences once the Python is built. JIT support is a compile-time dependency and there are no additional requirements for runtime.


I thought it would be nice to clarify that.
