From: "Kruemmelspalter" <Kruemmelspalter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/autokuma: init module
Date: Tue, 21 Apr 2026 16:08:03 +0000
Message-ID: <509610.rc3118805570@nixpkgs.nixlore.dev>
In-Reply-To: <509610.rc3118760887@nixpkgs.nixlore.dev>
References: <509610@nixpkgs.nixlore.dev> <509610.rc3118760887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509610#discussion_r3118805570
X-GitHub-Login: Kruemmelspalter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/autokuma.nix b/nixos/tests/autokuma.nix
> @@ -0,0 +1,92 @@
> [...]
> +      ];
> +
> +      services = {
> +        uptime-kuma = {
> +          enable = true;
> +          settings = {
> +            UPTIME_KUMA_HOST = kumaHost;
> +            UPTIME_KUMA_PORT = kumaPort;

https://github.com/louislam/uptime-kuma/wiki/Environment-Variables
it uses both, I think the ones without the `UPTIME_KUMA_` prefix are just there for compatibility reasons
