From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mautrix-discord: refactor
Date: Sat, 30 May 2026 18:46:06 +0000
Message-ID: <469813.rc3329151010@nixpkgs.nixlore.dev>
In-Reply-To: <469813.patch.4e861c2161d1@nixpkgs.nixlore.dev>
References: <469813@nixpkgs.nixlore.dev> <469813.patch.4e861c2161d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469813#discussion_r3329151010
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-discord.md b/nixos/modules/services/matrix/mautrix-discord.md
> @@ -0,0 +1,152 @@
> [...]
> +  services.mautrix-discord = {
> +    environmentFile = "/run/secrets/mautrix-discord-env";
> +    settings.bridge.login_shared_secret_map = {
> +      "example.com" = "$SHARED_SECRET";
> +    };
> +  };
> +}
> +```

~~~suggestion
```
where  `/run/secrets/mautrix-discord-env` contains
```
SHARED_SECRET=aProtectedSecret
```
~~~
