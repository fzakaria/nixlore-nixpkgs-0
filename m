From: "cassandracomar" <cassandracomar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/virtualisation: nixos-container improve imperative container options
Date: Thu, 22 Jan 2026 21:10:20 +0000
Message-ID: <478888.rc2718642796@nixpkgs.nixlore.dev>
In-Reply-To: <478888.patch.e7d317e15b8a@nixpkgs.nixlore.dev>
References: <478888@nixpkgs.nixlore.dev> <478888.patch.e7d317e15b8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478888#discussion_r2718642796
X-GitHub-Login: cassandracomar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-container/nixos-container.pl b/pkgs/by-name/ni/nixos-container/nixos-container.pl
> @@ -43,6 +43,12 @@ sub showHelp {
> [...]
>           [--host-address <string>]
>           [--local-address <string>]
> +          [--bind <host_path>:<container_path>]
> +          [--bind-ro <host_path>:<container_path>]
> +          [--system-call-filter <filter>]
> +          [--capability <cap>]
> +          [--drop-capability <cap>]
> +          [--extra-flags <string>]

formatting is a little off here
