From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/printers: collect provisioning into CUPS' `ExecStartPost`
Date: Tue, 15 Sep 2026 17:15:33 +0000
Message-ID: <558981.rc4018292555@nixpkgs.nixlore.dev>
In-Reply-To: <558981.rc4018232586@nixpkgs.nixlore.dev>
References: <558981@nixpkgs.nixlore.dev> <558981.rc4018232586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558981#discussion_r4018292555
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/printers.nix b/nixos/modules/hardware/printers.nix
> @@ -275,46 +269,9 @@ in
> [...]
> -        "cups.service"
> -        "ensure-printers.service"
> -      ];
> -      serviceConfig = {
> -        Type = "oneshot";
> -        RemainAfterExit = true;
> -      };
> -      path = with pkgs; [ cups ];

Never mind.
https://github.com/NixOS/nixpkgs/blob/418b4364809447c9bce66e1e52ce0a194e7b4160/nixos/modules/services/printing/cupsd.nix#L425
