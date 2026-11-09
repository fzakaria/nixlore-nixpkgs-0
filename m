From: "DerDennisOP" <DerDennisOP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/polkit: open helper sandbox for per-service u2f and yubico
Date: Mon, 09 Nov 2026 19:14:47 +0000
Message-ID: <585509.rc4516872691@nixpkgs.nixlore.dev>
In-Reply-To: <585509.patch.0872a5f84bc2@nixpkgs.nixlore.dev>
References: <585509@nixpkgs.nixlore.dev> <585509.patch.0872a5f84bc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585509#discussion_r4516872691
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/polkit.nix b/nixos/modules/security/polkit.nix
> @@ -16,6 +16,8 @@ let
>      ;
>  
>    cfg = config.security.polkit;
> +  # The agent helper runs only this PAM stack.

? remove
