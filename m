From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.luaposix: 34.1.1-1 -> 36.3-1
Date: Fri, 27 Feb 2026 15:45:23 +0000
Message-ID: <494581.c3973650581@nixpkgs.nixlore.dev>
In-Reply-To: <494581@nixpkgs.nixlore.dev>
References: <494581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494581#issuecomment-3973650581
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> fwiw, I needed all three of
> 
> ```nix
> [
>   bit32
>   std-normalize
>   libxcrypt
> ]
> ```
> 
> to get luaposix to build/work.

Was the xcrypt a runtime need ? build works without atm
