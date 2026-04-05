From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c64-debugger: fix the build against `gcc-15`
Date: Sun, 05 Apr 2026 18:12:41 +0000
Message-ID: <506263.c4189295690@nixpkgs.nixlore.dev>
In-Reply-To: <506263@nixpkgs.nixlore.dev>
References: <506263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506263#issuecomment-4189295690
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How about simply remove this line?

That would break it for pre-`c23` compilers. The correct fix would be to use `<stdbool.h>`, but that soulds a bit invasive for abandoned/forked project. I used the least invasive way to pin to a most recent supported C standard until the package is migrated/removed.
