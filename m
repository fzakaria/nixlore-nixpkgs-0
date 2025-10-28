From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.mingwW64.cairo
Date: Tue, 28 Oct 2025 21:27:27 +0000
Message-ID: <456516.c3458553402@nixpkgs.nixlore.dev>
In-Reply-To: <456516@nixpkgs.nixlore.dev>
References: <456516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456516#issuecomment-3458553402
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Proposed a trivial eval fix:
- https://github.com/NixOS/nixpkgs/pull/456589

With it applied it look s more like it never worked: `x86_64-windows` is unsupported platform and a bunch of dependencies break when target `windows`.
