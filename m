From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freescout: init at 1.8.225
Date: Thu, 25 Jun 2026 17:29:49 +0000
Message-ID: <535307.rc3476366715@nixpkgs.nixlore.dev>
In-Reply-To: <535307.patch.6814d230d792@nixpkgs.nixlore.dev>
References: <535307@nixpkgs.nixlore.dev> <535307.patch.6814d230d792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535307#discussion_r3476366715
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -626,8 +626,11 @@ in
>      inherit runTest;
>      forgejoPackage = pkgs.forgejo-lts;
>    };
> -  freenet = runTest ./freenet.nix;
> -  freeswitch = runTest ./freeswitch.nix;
> +  freenet = runTest ./freenet.nix { };

Note to self; actually fix that 
 before merge.
