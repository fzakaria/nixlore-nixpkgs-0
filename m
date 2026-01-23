From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ciscoPacketTracer9: init at 9.0.0
Date: Fri, 23 Jan 2026 00:43:32 +0000
Message-ID: <456650.c3787588889@nixpkgs.nixlore.dev>
In-Reply-To: <456650@nixpkgs.nixlore.dev>
References: <456650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456650#issuecomment-3787588889
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## `nixpkgs-review` result
> 
> Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).
> 
> Command: `nixpkgs-review pr 456650` Commit: `c4dbc4019150b6fbbfe2392872dbd8a4894e0fe0`
> ### `x86_64-linux`
> ❌ 1 package failed to build:

As the package uses `requireFile` to avoid legal issues, it will fail to build automatically, you manually need to download it and to your nix store.
