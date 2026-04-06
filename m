From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mautrix-discord: refactor
Date: Mon, 06 Apr 2026 17:17:36 +0000
Message-ID: <469813.rc3040662717@nixpkgs.nixlore.dev>
In-Reply-To: <469813.patch.4e861c2161d1@nixpkgs.nixlore.dev>
References: <469813@nixpkgs.nixlore.dev> <469813.patch.4e861c2161d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469813#discussion_r3040662717
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-discord.md b/nixos/modules/services/matrix/mautrix-discord.md
> @@ -0,0 +1,239 @@
> [...]
> +::: {.note}
> +The Mautrix-Discord user should be free of rate limiting. For Synapse, you can
> +configure this by setting the bridge bot user in
> +`services.matrix-synapse.settings.rc_message.per_second` exemptions or by
> +making it an admin user.
> +:::
> +
> +## Troubleshooting {#module-services-mautrix-discord-troubleshooting}

This entire section either contains basic things, repeat the beginning of this file, duplicate assertions
