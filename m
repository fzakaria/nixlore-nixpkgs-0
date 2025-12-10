From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Justfile: Initialise Justfile with common commands
Date: Wed, 10 Dec 2025 16:29:37 +0000
Message-ID: <467740.rc2607367821@nixpkgs.nixlore.dev>
In-Reply-To: <467740.patch.5f74000a1497@nixpkgs.nixlore.dev>
References: <467740@nixpkgs.nixlore.dev> <467740.patch.5f74000a1497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467740#discussion_r2607367821
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/Justfile b/Justfile
> @@ -0,0 +1,42 @@
> +# Format
> +#
> +# Formats all files
> +fmt:
> +	nix fmt

between running just fmt and nix fmt, we do not gain anything
