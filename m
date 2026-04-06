From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mautrix-discord: refactor
Date: Mon, 06 Apr 2026 17:14:25 +0000
Message-ID: <469813.rc3040649433@nixpkgs.nixlore.dev>
In-Reply-To: <469813.patch.4e861c2161d1@nixpkgs.nixlore.dev>
References: <469813@nixpkgs.nixlore.dev> <469813.patch.4e861c2161d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469813#discussion_r3040649433
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-discord.md b/nixos/modules/services/matrix/mautrix-discord.md
> @@ -0,0 +1,239 @@
> [...]
> +```
> +
> +::: {.note}
> +You'll need to configure your reverse proxy to route `discord-media.example.com`
> +to the bridge's media endpoint. See the
> +[direct media documentation](https://docs.mau.fi/bridges/go/discord/direct-media.html)
> +for details.
> +:::

Why not make this a nixos option?
