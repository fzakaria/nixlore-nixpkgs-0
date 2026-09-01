From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zerobyte: init at 0.42.0 and add module
Date: Tue, 01 Sep 2026 17:58:50 +0000
Message-ID: <557765.rc3906892351@nixpkgs.nixlore.dev>
In-Reply-To: <557765.rc3904304345@nixpkgs.nixlore.dev>
References: <557765@nixpkgs.nixlore.dev> <557765.rc3904304345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557765#discussion_r3906892351
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/zerobyte.nix b/nixos/modules/services/web-apps/zerobyte.nix
> @@ -0,0 +1,262 @@
> [...]
> +      after = [ "network.target" ];
> +
> +      environment = {
> +        NODE_ENV = "production";
> +        HOST = cfg.host;
> +        PORT = toString cfg.port;
> +        BASE_URL = cfg.baseUrl;
> +        TZ = cfg.timezone;

I rewrote the parts now.
