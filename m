From: "Gabgobie" <Gabgobie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: add Prometheus exporter support
Date: Fri, 19 Jun 2026 00:03:07 +0000
Message-ID: <532714.rc3439560023@nixpkgs.nixlore.dev>
In-Reply-To: <532714.patch.8cb77e08d610@nixpkgs.nixlore.dev>
References: <532714@nixpkgs.nixlore.dev> <532714.patch.8cb77e08d610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532714#discussion_r3439560023
X-GitHub-Login: Gabgobie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/samba/4.x.nix b/pkgs/servers/samba/4.x.nix
> @@ -46,6 +48,7 @@
>    enablePrinting ? false,
>    cups,
>    enableProfiling ? true,
> +  enablePrometheusExporter ? true,

Shouldn't this be false by default and only enabled via override for the samba4Full package?

https://github.com/NixOS/nixpkgs/blob/f3cbc10697c089fc4ab3668aadf20daa3953a8b1/pkgs/top-level/all-packages.nix#L7711-L7720
