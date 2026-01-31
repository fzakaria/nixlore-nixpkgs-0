From: "jeltsch" <jeltsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: add rule for `pam_umask`
Date: Sat, 31 Jan 2026 09:52:53 +0000
Message-ID: <464322.rc2749289952@nixpkgs.nixlore.dev>
In-Reply-To: <464322.rc2656567565@nixpkgs.nixlore.dev>
References: <464322@nixpkgs.nixlore.dev> <464322.rc2656567565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464322#discussion_r2749289952
X-GitHub-Login: jeltsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -2208,6 +2221,8 @@ in
>        };
>      };
>  
> +    security.pam.enableUMask = lib.mkEnableOption "umask PAM module";

There is an article missing in the text: it must be “the umask PAM module” (compare to the text for `enableOTPW`). What is the easiest way of getting this into NixOS?
