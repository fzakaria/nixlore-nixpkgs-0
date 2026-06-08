From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authentik: add updateScript
Date: Mon, 08 Jun 2026 07:19:16 +0000
Message-ID: <492436.rc3371408116@nixpkgs.nixlore.dev>
In-Reply-To: <492436.patch.b555e11d5a05@nixpkgs.nixlore.dev>
References: <492436@nixpkgs.nixlore.dev> <492436.patch.b555e11d5a05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492436#discussion_r3371408116
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/authentik/proxy.nix b/pkgs/by-name/au/authentik/proxy.nix
> @@ -2,13 +2,13 @@
> [...]
> +  proxy,
>  }:
>  
>  buildGoModule {
>    pname = "authentik-proxy-outpost";
>    inherit (authentik) version src;
> -  inherit vendorHash;
> +  inherit (proxy) vendorHash;

This reads like it should be infinite recursion.?
*Edit*: I'm not saying it is, but it looks like it might be.
