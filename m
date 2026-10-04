From: "vitto4" <vitto4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scholarsome: init at 1.2.0-unstable-2024-07-24, nixos/scholarsome: init
Date: Sun, 04 Oct 2026 15:13:02 +0000
Message-ID: <544112.rc4178205620@nixpkgs.nixlore.dev>
In-Reply-To: <544112.rc4160056705@nixpkgs.nixlore.dev>
References: <544112@nixpkgs.nixlore.dev> <544112.rc4160056705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544112#discussion_r4178205620
X-GitHub-Login: vitto4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/scholarsome.nix b/nixos/modules/services/web-apps/scholarsome.nix
> @@ -0,0 +1,281 @@
> [...]
> +      save = [
> +        [
> +          900
> +          1
> +        ]
> +      ];
> +      appendOnly = true;
> +      settings.appendfilename = "appendonly.aof";

I got these from the upstream `compose.yml` :

https://github.com/hwgilbert16/scholarsome/blob/a0ce78c5ce26015f22a57cc38fde2747d676f96a/compose.yml#L8-L13

Either way is probably fine though, do you think I should switch back to the defaults ?
