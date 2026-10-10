From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yamtrack: init at 0.26.3; nixos/yamtrack: init module; package dependencies
Date: Sat, 10 Oct 2026 23:42:15 +0000
Message-ID: <501051.rc4239612030@nixpkgs.nixlore.dev>
In-Reply-To: <501051.patch.f59dea8718b1@nixpkgs.nixlore.dev>
References: <501051@nixpkgs.nixlore.dev> <501051.patch.f59dea8718b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501051#discussion_r4239612030
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/yamtrack.nix b/nixos/modules/services/web-apps/yamtrack.nix
> @@ -0,0 +1,187 @@
> [...]
> +            alias = "${cfg.package.staticFiles}/";
> +            extraConfig = ''
> +              expires 30d;
> +              add_header Cache-Control "public";
> +
> +              add_header X-Frame-Options "SAMEORIGIN" always;
> +              add_header X-Content-Type-Options "nosniff" always;
> +              add_header Referrer-Policy "no-referrer-when-downgrade" always;

same as above
