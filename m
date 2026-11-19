From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/udev: Add `rules` attrset option
Date: Thu, 19 Nov 2026 07:49:31 +0000
Message-ID: <589625.rc4625767208@nixpkgs.nixlore.dev>
In-Reply-To: <589625.rc4610310032@nixpkgs.nixlore.dev>
References: <589625@nixpkgs.nixlore.dev> <589625.rc4610310032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589625#discussion_r4625767208
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
> @@ -406,6 +423,22 @@ in
>    ###### implementation
>  
>    config = lib.mkIf cfg.enable {
> +    warnings = lib.optional (cfg.extraRules != options.services.udev.extraRules.default) ''

Probably worth discussing as part of the other comment.
