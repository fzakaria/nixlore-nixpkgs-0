From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyphanet: rename from freenet
Date: Wed, 19 Aug 2026 22:38:09 +0000
Message-ID: <554495.rc3817225605@nixpkgs.nixlore.dev>
In-Reply-To: <554495.patch.ed67a1e3aaaa@nixpkgs.nixlore.dev>
References: <554495@nixpkgs.nixlore.dev> <554495.patch.ed67a1e3aaaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554495#discussion_r3817225605
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -124,7 +124,7 @@ in
>        datadog = 76;
>        lighttpd = 77;
>        lightdm = 78;
> -      freenet = 79;
> +      hyphanet = 79;

this cannot run with `DynamicUser = true` instead?
