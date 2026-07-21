From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/logrotate: Copy configFile to /etc, remove option
Date: Tue, 21 Jul 2026 19:07:38 +0000
Message-ID: <512581.rc3624986624@nixpkgs.nixlore.dev>
In-Reply-To: <512581.rc3615305708@nixpkgs.nixlore.dev>
References: <512581@nixpkgs.nixlore.dev> <512581.rc3615305708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512581#discussion_r3624986624
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
> @@ -81,6 +81,8 @@
>  
>  - `matrix-appservice-discord` was removed from nixpkgs along with its NixOS module (`services.matrix-appservice-discord`) as it is no longer actively maintained upstream. Use the actively-maintained puppeting bridge [`mautrix-discord`](#opt-services.mautrix-discord.enable) instead.
>  
> +- `services.logrotate.configFile` has been removed. If you still need to load a config from another directory, use `include` directives within `config.logrotate.settings`.

Ah whoops yep.
