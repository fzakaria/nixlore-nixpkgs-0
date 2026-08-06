From: "accelbread" <accelbread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/btrfs: add crypto modules only for kernel < 7.0
Date: Thu, 06 Aug 2026 02:28:32 +0000
Message-ID: <540943.rc3725479899@nixpkgs.nixlore.dev>
In-Reply-To: <540943.rc3719316170@nixpkgs.nixlore.dev>
References: <540943@nixpkgs.nixlore.dev> <540943.rc3719316170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540943#discussion_r3725479899
X-GitHub-Login: accelbread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/btrfs.nix b/nixos/modules/tasks/filesystems/btrfs.nix
> @@ -95,6 +94,10 @@ in
>          "sha256" # Should be baked into our kernel, just to be sure
>          "blake2b-256"
>        ];
> +    })
> +
> +    (mkIf inInitrd {

Updated.
