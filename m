From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] consul-alerts: fix meta description
Date: Wed, 27 Aug 2025 12:15:48 +0000
Message-ID: <437476.rc2303749705@nixpkgs.nixlore.dev>
In-Reply-To: <437476.patch.66fb65e0eddb@nixpkgs.nixlore.dev>
References: <437476@nixpkgs.nixlore.dev> <437476.patch.66fb65e0eddb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437476#discussion_r2303749705
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/consul-alerts/package.nix b/pkgs/by-name/co/consul-alerts/package.nix
> @@ -25,7 +25,7 @@ buildGoModule rec {
>  
>    meta = with lib; {
>      mainProgram = "consul-alerts";
> -    description = "Extendable open source continuous integration server";
> +    description = "A highly available daemon for sending notifications and reminders based on Consul health checks";

```suggestion
    description = "Highly available daemon for sending notifications and reminders based on Consul health checks";
```
