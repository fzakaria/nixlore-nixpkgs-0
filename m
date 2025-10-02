From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anubis: add support for a dedicated RuntimeDirectory per instance
Date: Thu, 02 Oct 2025 01:29:33 +0000
Message-ID: <437667.rc2396405603@nixpkgs.nixlore.dev>
In-Reply-To: <437667.rc2347259692@nixpkgs.nixlore.dev>
References: <437667@nixpkgs.nixlore.dev> <437667.rc2347259692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437667#discussion_r2396405603
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/anubis.nix b/nixos/tests/anubis.nix
> @@ -1,4 +1,36 @@
>  { lib, ... }:
> +let
> +  legacyBotPolicyJSON = ''

I made that PR a while before they switched over to YAML and it had been sitting for a really long time, I was considering re-doing it with the new system but it got merged before I had a chance to. This is a good change for now though, thank you.
