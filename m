From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudflared: 2026.10.1 -> 2026.10.3
Date: Thu, 22 Oct 2026 00:15:38 +0000
Message-ID: <576762.rc4343295715@nixpkgs.nixlore.dev>
In-Reply-To: <576762.patch.6ed958b166ec@nixpkgs.nixlore.dev>
References: <576762@nixpkgs.nixlore.dev> <576762.patch.6ed958b166ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576762#discussion_r4343295715
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cloudflared/package.nix b/pkgs/by-name/cl/cloudflared/package.nix
> @@ -9,13 +9,13 @@
>  
>  buildGo127Module (finalAttrs: {
>    pname = "cloudflared";
> -  version = "2026.10.1";
> +  version = "2026.10.2";

`2026.10.3` is available from upstream: https://github.com/cloudflare/cloudflared/releases/tag/2026.10.3
