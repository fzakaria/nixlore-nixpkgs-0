From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: add rule for `pam_umask`
Date: Sun, 04 Jan 2026 05:24:16 +0000
Message-ID: <464322.rc2659392864@nixpkgs.nixlore.dev>
In-Reply-To: <464322.rc2656567565@nixpkgs.nixlore.dev>
References: <464322@nixpkgs.nixlore.dev> <464322.rc2656567565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464322#discussion_r2659392864
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -2208,6 +2221,8 @@ in
>        };
>      };
>  
> +    security.pam.enableUMask = lib.mkEnableOption "umask PAM module";

Ah, so at least `login` and `systemd-user` need it. Okay, the default rule stack is fine then. What's one more rule? :melting_face:
