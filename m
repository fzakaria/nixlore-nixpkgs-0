From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cyrus_sasl: add support for MySQL with `auxprop_plugin: sql`
Date: Thu, 08 Jan 2026 07:24:12 +0000
Message-ID: <462806.rc2671184386@nixpkgs.nixlore.dev>
In-Reply-To: <462806.rc2664912478@nixpkgs.nixlore.dev>
References: <462806@nixpkgs.nixlore.dev> <462806.rc2664912478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462806#discussion_r2671184386
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cy/cyrus_sasl/package.nix b/pkgs/by-name/cy/cyrus_sasl/package.nix
> @@ -13,6 +14,7 @@
>    fixDarwinDylibNames,
>    autoreconfHook,
>    enableLdap ? false,
> +  enableMySQL ? true,

In my system there's nothing depends on `cyrus_sasl` as I've switched to https://www.postfix.org/SASL_README.html#server_dovecot so I don't know why changing it would cause mass rebuild.
