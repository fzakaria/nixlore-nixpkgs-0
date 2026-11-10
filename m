From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] home-assistant: 2026.10.4 -> 2026.11.1
Date: Tue, 10 Nov 2026 19:20:15 +0000
Message-ID: <583840.rc4529423960@nixpkgs.nixlore.dev>
In-Reply-To: <583840.rc4528875864@nixpkgs.nixlore.dev>
References: <583840@nixpkgs.nixlore.dev> <583840.rc4528875864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583840#discussion_r4529423960
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
> @@ -44,7 +46,9 @@ let
>          postPatch = null;
>        };
>  
> -      anthropic = self.anthropic_0;
> +      aiobotocore = super.aiobotocore_3_7;
> +
> +      anthropic = super.anthropic_2;

but we can rebase to gain https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/anthropic/default.nix
