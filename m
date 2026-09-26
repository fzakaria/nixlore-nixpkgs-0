From: "mfrw" <mfrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: 1.102.4 -> 1.102.5
Date: Sat, 26 Sep 2026 02:53:50 +0000
Message-ID: <567022.rc4109943070@nixpkgs.nixlore.dev>
In-Reply-To: <567022.patch.075adcb04431@nixpkgs.nixlore.dev>
References: <567022@nixpkgs.nixlore.dev> <567022.patch.075adcb04431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567022#discussion_r4109943070
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tailscale/package.nix b/pkgs/by-name/ta/tailscale/package.nix
> @@ -24,7 +24,7 @@
>  
>  buildGoModule (finalAttrs: {
>    pname = "tailscale";
> -  version = "1.102.4";
> +  version = "1.102.5";

Looks like this is still unreleased, as per tailscale release page.
