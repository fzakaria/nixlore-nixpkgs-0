From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/autokuma: init module
Date: Tue, 21 Apr 2026 16:00:11 +0000
Message-ID: <509610.rc3118760887@nixpkgs.nixlore.dev>
In-Reply-To: <509610.patch.2d25e7db1721@nixpkgs.nixlore.dev>
References: <509610@nixpkgs.nixlore.dev> <509610.patch.2d25e7db1721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509610#discussion_r3118760887
X-GitHub-Login: hmenke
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

I think this is just `HOST` and `PORT`, no?

https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/monitoring/uptime-kuma.nix#L45-L51


```suggestion
            HOST = kumaHost;
            PORT = kumaPort;
```
