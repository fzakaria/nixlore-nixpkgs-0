From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/oo7: module improvements
Date: Thu, 30 Jul 2026 06:37:06 +0000
Message-ID: <544377.rc3680528415@nixpkgs.nixlore.dev>
In-Reply-To: <544377.rc3673522243@nixpkgs.nixlore.dev>
References: <544377@nixpkgs.nixlore.dev> <544377.rc3673522243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544377#discussion_r3680528415
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -680,9 +680,10 @@ let
> [...]
>            enable = lib.mkEnableOption ''
> -            automatically unlock the user's default Session Keyring using pam_oo7.
> -            If the user's login password does not match their keyring password,
> -            oo7 will prompt separately after login.
> +            oo7's pam module, which automatically unlocks the user's default
> +            Session Keyring using pam_oo7. If the user's login password does
> +            not match their keyring password, oo7 may prompt separately
> +            after login

`lib.mkEnableOption` already adds it. You can see in the image attached it is duplicated
