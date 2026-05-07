From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/home-assistant: open sonos component specific ports when in use and openFirewall is true
Date: Thu, 07 May 2026 17:30:35 +0000
Message-ID: <497705.rc3203468543@nixpkgs.nixlore.dev>
In-Reply-To: <497705.patch.02080bb9b191@nixpkgs.nixlore.dev>
References: <497705@nixpkgs.nixlore.dev> <497705.patch.02080bb9b191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497705#discussion_r3203468543
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
> @@ -35,6 +35,7 @@ let
>      mkOption
>      mkRemovedOptionModule
>      mkRenamedOptionModule
> +    optional

```suggestion
```
