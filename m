From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cyrus_sasl: add support for MySQL with `auxprop_plugin: sql`
Date: Tue, 06 Jan 2026 13:23:02 +0000
Message-ID: <462806.rc2664912478@nixpkgs.nixlore.dev>
In-Reply-To: <462806.patch.35bfff50a04f@nixpkgs.nixlore.dev>
References: <462806@nixpkgs.nixlore.dev> <462806.patch.35bfff50a04f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462806#discussion_r2664912478
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cy/cyrus_sasl/package.nix b/pkgs/by-name/cy/cyrus_sasl/package.nix
> @@ -13,6 +14,7 @@
>    fixDarwinDylibNames,
>    autoreconfHook,
>    enableLdap ? false,
> +  enableMySQL ? true,

I am not sure if we should default this to on. Maybe we should override it to true for postfix only?
