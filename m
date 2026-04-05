From: "alemonmk" <alemonmk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] warpgate 0.18.0 -> 0.21.1
Date: Sun, 05 Apr 2026 10:42:03 +0000
Message-ID: <497606.rc3036705312@nixpkgs.nixlore.dev>
In-Reply-To: <497606.rc3036593716@nixpkgs.nixlore.dev>
References: <497606@nixpkgs.nixlore.dev> <497606.rc3036593716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497606#discussion_r3036705312
X-GitHub-Login: alemonmk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/warpgate.nix b/nixos/modules/services/security/warpgate.nix
> @@ -297,17 +337,6 @@ in
>                  type = nullOr str;
>                };
>              };
> -            config_provider = mkOption {

~~Done, thanks!~~
~~How do we do it when submodules is involved?~~
Looks like we cannot do that because of https://github.com/NixOS/nixpkgs/issues/96006.
