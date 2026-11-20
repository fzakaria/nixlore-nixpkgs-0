From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shogihome: fix darwin sandboxed build
Date: Fri, 20 Nov 2026 13:36:21 +0000
Message-ID: <590812.c7040908205@nixpkgs.nixlore.dev>
In-Reply-To: <590812@nixpkgs.nixlore.dev>
References: <590812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590812#issuecomment-7040908205
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Built on aarch64-darwin, the build itself works now, but the app crashes on launch:
> 
> ```
>     $ open result/Applications/ShogiHome.app
>     -> "ShogiHome quit unexpectedly"
> ```

Please give it another try, I tested on my mac mini and it now launches correctly after adding re-signing to the build.
