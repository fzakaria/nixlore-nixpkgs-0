From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mautrix-discord: refactor
Date: Mon, 06 Apr 2026 17:13:53 +0000
Message-ID: <469813.rc3040647066@nixpkgs.nixlore.dev>
In-Reply-To: <469813.patch.4e861c2161d1@nixpkgs.nixlore.dev>
References: <469813@nixpkgs.nixlore.dev> <469813.patch.4e861c2161d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469813#discussion_r3040647066
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-discord.md b/nixos/modules/services/matrix/mautrix-discord.md
> @@ -0,0 +1,239 @@
> [...]
> +1. Set [](#opt-services.mautrix-discord.enable) to `true`. The service will use
> +   SQLite by default.
> +2. Configure the required settings for your homeserver and appservice:
> +   - [](#opt-services.mautrix-discord.settings.homeserver.address) - Your Matrix homeserver URL
> +   - [](#opt-services.mautrix-discord.settings.homeserver.domain) - Your Matrix homeserver domain
> +   - [](#opt-services.mautrix-discord.settings.appservice.address) - The address where the bridge will listen
> +   - [](#opt-services.mautrix-discord.settings.appservice.port) - The port where the bridge will listen
> +   - [](#opt-services.mautrix-discord.settings.bridge.permissions) - Who can use the bridge

```suggestion
2. Configure the required settings for your homeserver and appservice:
   - [](#opt-services.mautrix-discord.settings.homeserver.address)
   - [](#opt-services.mautrix-discord.settings.homeserver.domain)
   - [](#opt-services.mautrix-discord.settings.appservice.address)
   - [](#opt-services.mautrix-discord.settings.appservice.port)
   - [](#opt-services.mautrix-discord.settings.bridge.permissions)
```
we kinda repeat the descriptions here
