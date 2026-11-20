From: "naderhaj" <naderhaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shogihome: fix darwin sandboxed build
Date: Fri, 20 Nov 2026 13:18:33 +0000
Message-ID: <590812.r5993306566@nixpkgs.nixlore.dev>
In-Reply-To: <590812@nixpkgs.nixlore.dev>
References: <590812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590812#pullrequestreview-5993306566
X-GitHub-Login: naderhaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built on aarch64-darwin, the build itself works now, but the app crashes on launch:

```
    $ open result/Applications/ShogiHome.app
    -> "ShogiHome quit unexpectedly"
```
