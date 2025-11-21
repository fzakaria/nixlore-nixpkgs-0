From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/send: change type of passwordFile to str
Date: Fri, 21 Nov 2025 14:49:16 +0000
Message-ID: <463212.rc2550009073@nixpkgs.nixlore.dev>
In-Reply-To: <463212.rc2542719825@nixpkgs.nixlore.dev>
References: <463212@nixpkgs.nixlore.dev> <463212.rc2542719825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463212#discussion_r2550009073
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/send.nix b/nixos/modules/services/web-servers/send.nix
> @@ -112,11 +112,11 @@ in
>          };
>  
>          passwordFile = mkOption {
> -          type = types.nullOr types.path;
> +          type = types.nullOr types.str;

Done. Thanks!
