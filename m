From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ipa: cleanup
Date: Fri, 03 Oct 2025 10:38:24 +0000
Message-ID: <448060.rc2401492679@nixpkgs.nixlore.dev>
In-Reply-To: <448060.rc2400412837@nixpkgs.nixlore.dev>
References: <448060@nixpkgs.nixlore.dev> <448060.rc2400412837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448060#discussion_r2401492679
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/ipa.nix b/nixos/modules/security/ipa.nix
> @@ -226,58 +228,61 @@ in
>              4. Restart sssd systemd service: sudo systemctl restart sssd
>  
>          EOF
> +        # let service fail, to raise awaitness

yeah ;D
