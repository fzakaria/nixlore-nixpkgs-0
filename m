From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] intel-graphics-compiler: move opencl-clang into the package
Date: Wed, 10 Sep 2025 23:50:14 +0000
Message-ID: <440534.r3208205246@nixpkgs.nixlore.dev>
In-Reply-To: <440534@nixpkgs.nixlore.dev>
References: <440534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440534#pullrequestreview-3208205246
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM of course, thanks!

I believe that if the compiler works with one runtime it should work with the other, from what I’ve seen about the architecture, or at least I’d expect if it breaks it’ll be the other way around (new compiler violates expectations of the old runtime).

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
