From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] home-assistant: 2026.10.4 -> 2026.11.1
Date: Tue, 10 Nov 2026 22:09:58 +0000
Message-ID: <583840.rc4531187046@nixpkgs.nixlore.dev>
In-Reply-To: <583840.rc4529889405@nixpkgs.nixlore.dev>
References: <583840@nixpkgs.nixlore.dev> <583840.rc4529889405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583840#discussion_r4531187046
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
> @@ -44,7 +46,7 @@ let
>          postPatch = null;
>        };
>  
> -      anthropic = self.anthropic_0;
> +      aiobotocore = super.aiobotocore_3_7;

Yes.
