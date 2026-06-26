From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/swap: trigger device readiness
Date: Fri, 26 Jun 2026 02:02:03 +0000
Message-ID: <530286.rc3478740556@nixpkgs.nixlore.dev>
In-Reply-To: <530286.rc3432691714@nixpkgs.nixlore.dev>
References: <530286@nixpkgs.nixlore.dev> <530286.rc3432691714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530286#discussion_r3478740556
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/swap.nix b/nixos/modules/config/swap.nix
> @@ -329,6 +334,7 @@ in
>                    )
>                  } ${sw.device} ${sw.deviceName}
>                  mkswap ${sw.realDevice}

Feel free to PR.
