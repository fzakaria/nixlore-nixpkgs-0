From: "Yethal" <Yethal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nushell: mv plugins under by-name/, add nushell.withPlugins via makeBinaryWrapper, add nixos nushell module
Date: Sun, 19 Jul 2026 09:49:15 +0000
Message-ID: <543446.c5015262354@nixpkgs.nixlore.dev>
In-Reply-To: <543446@nixpkgs.nixlore.dev>
References: <543446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543446#issuecomment-5015262354
X-GitHub-Login: Yethal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Yethal home-manager provides [`programs.nushell.plugins`](https://github.com/nix-community/home-manager/blob/master/modules/programs/nushell.nix#L296) for configuration, so I thought t'd be nice if nixpkgs offered it as well. The approach they took was writing a plugin config file to `${cfg.configDir}/plugin.msgpackz`.
> 
The correct approach is to port this over to nixpkgs, not wrap a login shell with bash
