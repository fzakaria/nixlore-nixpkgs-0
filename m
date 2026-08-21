From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/soju: sandbox soju
Date: Fri, 21 Aug 2026 15:48:45 +0000
Message-ID: <549455.rc3831655319@nixpkgs.nixlore.dev>
In-Reply-To: <549455.patch.fbb8658a1fd2@nixpkgs.nixlore.dev>
References: <549455@nixpkgs.nixlore.dev> <549455.patch.fbb8658a1fd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549455#discussion_r3831655319
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/soju.nix b/nixos/modules/services/networking/soju.nix
> @@ -154,6 +154,39 @@ in
> [...]
> +          "~@module"
> +          "~@mount"
> +          "~@obsolete"
> +          "~@privileged"
> +          "~@raw-io"
> +          "~@reboot"
> +          "~@resources"
> +          "~@swap"

I believe most of these are excluded by the positive `@system-service` filter.


```suggestion
          "@system-service"
          "~@privileged"
          "~@resources"
```
