From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lasuite-messages: init at 0.10.0; nixos/lasuite-messages: init
Date: Sat, 03 Oct 2026 15:41:33 +0000
Message-ID: <569727.rc4173771692@nixpkgs.nixlore.dev>
In-Reply-To: <569727.patch.5b96e08222e2@nixpkgs.nixlore.dev>
References: <569727@nixpkgs.nixlore.dev> <569727.patch.5b96e08222e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569727#discussion_r4173771692
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lasuite-messages.nix b/nixos/modules/services/web-apps/lasuite-messages.nix
> @@ -0,0 +1,492 @@
> [...]
> +
> +        :::{.note}
> +        If not specified, a secret key is automatically generated and stored in the state directory.
> +        :::
> +      '';
> +    };
> +
> +    s3Url = mkOption {

Never used.
