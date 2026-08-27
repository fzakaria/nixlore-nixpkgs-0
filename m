From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyphanet: rename from freenet
Date: Thu, 27 Aug 2026 14:12:14 +0000
Message-ID: <554495.rc3872544317@nixpkgs.nixlore.dev>
In-Reply-To: <554495.rc3817225605@nixpkgs.nixlore.dev>
References: <554495@nixpkgs.nixlore.dev> <554495.rc3817225605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554495#discussion_r3872544317
X-GitHub-Login: Skyb0rg007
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

Do I need to make this dependent on `system.stateVersion`? Or does that not matter for removing the hard-coded ids.

Edit: took a look at other examples -- not using hard coded ids.
