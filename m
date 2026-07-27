From: "nemoola" <nemoola@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tailscale-serve: wait for backend readiness
Date: Mon, 27 Jul 2026 12:08:13 +0000
Message-ID: <546003.rc3656907169@nixpkgs.nixlore.dev>
In-Reply-To: <546003.rc3653748509@nixpkgs.nixlore.dev>
References: <546003@nixpkgs.nixlore.dev> <546003.rc3653748509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546003#discussion_r3656907169
X-GitHub-Login: nemoola
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale-serve.nix b/nixos/modules/services/networking/tailscale-serve.nix
> @@ -135,6 +141,13 @@ in
>  
>        restartTriggers = [ configFile ];
>  
> +      preStart = ''

The loop is bounded by systemd's start timeout.

Translated with GPT-5.6-sol.
