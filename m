From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cyrus_sasl: add support for MySQL with `auxprop_plugin: sql`
Date: Tue, 06 Jan 2026 14:51:13 +0000
Message-ID: <462806.rc2665190854@nixpkgs.nixlore.dev>
In-Reply-To: <462806.rc2664912478@nixpkgs.nixlore.dev>
References: <462806@nixpkgs.nixlore.dev> <462806.rc2664912478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462806#discussion_r2665190854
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

Is this the cause of [mass rebuild](https://github.com/NixOS/nixpkgs/actions/runs/20712954246/job/59457523793?pr=462806)?
