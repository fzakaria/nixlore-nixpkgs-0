From: "theobori" <theobori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/modules/services/web-apps/websurfx.nix: error converting Lua nil to u8 (expected number or string coercible to number)
Date: Sat, 29 Aug 2026 09:31:04 +0000
Message-ID: <529636.c5461562000@nixpkgs.nixlore.dev>
In-Reply-To: <529636@nixpkgs.nixlore.dev>
References: <529636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529636#issuecomment-5461562000
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am seeing this problem as well, but I don't know where you got that file. The one in /etc/xdg/websurfx/config.lua seems to be a default as it doesn't reflect my port setting.
> 
> my settings are simply
> 
> ```
> websurfx = {
>   enable = true;
>   settings = {
>     port = 5090;
>   };
> };
> ```
> 
> Is this issue still unresolved?

It should be resolved when https://github.com/NixOS/nixpkgs/pull/530794 will be merged.
