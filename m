From: "Superredstone" <Superredstone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotiflac: init at 7.1.6
Date: Thu, 19 Feb 2026 19:56:03 +0000
Message-ID: <486412.c3929594653@nixpkgs.nixlore.dev>
In-Reply-To: <486412@nixpkgs.nixlore.dev>
References: <486412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486412#issuecomment-3929594653
X-GitHub-Login: Superredstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## `nixpkgs-review` result
> 
> Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).
> 
> Command: `nixpkgs-review pr 486412` Commit: `7be11aeafb2acbe8b9d539764f5781f168df1d59`
> ### `aarch64-darwin`
> ❌ 1 package failed to build:

to solve this do i  have to do something like the following? 

```nix
platforms = [ "x86_64-linux" "x86_64-darwin" "aarch64-linux"];
```
