From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/systems: Add IEEE longdouble format
Date: Mon, 11 Aug 2025 13:59:00 +0000
Message-ID: <432809.rc2266866914@nixpkgs.nixlore.dev>
In-Reply-To: <432809.patch.7425ef5eef9a@nixpkgs.nixlore.dev>
References: <432809@nixpkgs.nixlore.dev> <432809.patch.7425ef5eef9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432809#discussion_r2266866914
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -348,6 +348,8 @@ let
>  
>          darwinArch = parse.darwinArch final.parsed.cpu;
>  
> +        IEEE_longdouble = parse.IEEE_longdouble final.parsed.cpu;

This should be `longDouble` or something and is properly part of the ABI, not the CPU.
