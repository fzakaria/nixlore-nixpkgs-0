From: "sweenu" <sweenu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lldap: use systemd's LoadCredential for secrets
Date: Mon, 29 Sep 2025 12:18:46 +0000
Message-ID: <445260.rc2387739142@nixpkgs.nixlore.dev>
In-Reply-To: <445260.rc2370303283@nixpkgs.nixlore.dev>
References: <445260@nixpkgs.nixlore.dev> <445260.rc2370303283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445260#discussion_r2387739142
X-GitHub-Login: sweenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/lldap.nix b/nixos/modules/services/databases/lldap.nix
> @@ -149,6 +187,8 @@ in
>              default = null;
>              description = ''
>                Path to a file containing the JWT secret.
> +
> +              **Deprecated**: Use `credentials.LLDAP_JWT_SECRET_FILE` instead.

Okay, removed the deprecation.
