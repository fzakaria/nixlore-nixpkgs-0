From: "ungeskriptet" <ungeskriptet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tinyauth: add enableUnixSocket option
Date: Thu, 30 Jul 2026 18:21:52 +0000
Message-ID: <516128.rc3685220150@nixpkgs.nixlore.dev>
In-Reply-To: <516128.rc3665196820@nixpkgs.nixlore.dev>
References: <516128@nixpkgs.nixlore.dev> <516128.rc3665196820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516128#discussion_r3685220150
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/tinyauth.nix b/nixos/modules/services/security/tinyauth.nix
> @@ -149,6 +149,11 @@ in
>        default = "tinyauth";
>        description = "Group account under which Tinyauth runs.";
>      };
> +
> +    enableUnixSocket = mkEnableOption ''
> +      Whether to enable a UNIX domain socket at `/run/tinyauth/tinyauth.sock`
> +      instead of listening on an IP address and port.
> +    '';

Thanks, fixed.
