From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] home-assistant: 2026.10.4 -> 2026.11.1
Date: Sat, 07 Nov 2026 00:06:12 +0000
Message-ID: <583840.rc4498940445@nixpkgs.nixlore.dev>
In-Reply-To: <583840.patch.7f7fa763267c@nixpkgs.nixlore.dev>
References: <583840@nixpkgs.nixlore.dev> <583840.patch.7f7fa763267c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583840#discussion_r4498940445
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
> @@ -98,6 +105,35 @@ let
>          doCheck = false; # no tests
>        });
>  
> +      openai = super.openai.overridePythonAttrs (oldAttrs: {
> +        version = "3.26.0";

I assume the version on staging-next would work without an override. How about we make this PR target staging-next?
