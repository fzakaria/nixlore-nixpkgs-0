From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] discord{,-ptb,-canary,-development}: bump linux versions
Date: Fri, 21 Nov 2025 17:06:01 +0000
Message-ID: <463736.rc2550432027@nixpkgs.nixlore.dev>
In-Reply-To: <463736.patch.0f453163734d@nixpkgs.nixlore.dev>
References: <463736@nixpkgs.nixlore.dev> <463736.patch.0f453163734d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463736#discussion_r2550432027
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/default.nix b/pkgs/applications/networking/instant-messengers/discord/default.nix
> @@ -51,11 +51,11 @@ let
>          self = discord-canary;
>        };
>        discord-development = rec {
> -        version = "0.0.89";
> +        version = "0.0.234";

The newest version is `0.0.92` they did a version number reset on this ones and `0.0.234` was the last version before the reset.

```suggestion
        version = "0.0.92";
```
