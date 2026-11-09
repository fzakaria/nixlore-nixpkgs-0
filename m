From: "ryan4yin" <ryan4yin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/polkit: open helper sandbox for per-service u2f and yubico
Date: Mon, 09 Nov 2026 23:52:24 +0000
Message-ID: <585509.rc4519392676@nixpkgs.nixlore.dev>
In-Reply-To: <585509.rc4516881144@nixpkgs.nixlore.dev>
References: <585509@nixpkgs.nixlore.dev> <585509.rc4516881144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585509#discussion_r4519392676
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/pam/pam-u2f-polkit.nix b/nixos/tests/pam/pam-u2f-polkit.nix
> @@ -86,5 +97,17 @@
>          "--property=ProtectHome=read-only "
>          "pamu2fcfg"
>      )
> +
> +    # U2F for polkit alone opens the sandbox the same way.

Same, Removed.
