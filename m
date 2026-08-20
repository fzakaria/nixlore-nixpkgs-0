From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyphanet: rename from freenet
Date: Thu, 20 Aug 2026 12:25:52 +0000
Message-ID: <554495.rc3821519155@nixpkgs.nixlore.dev>
In-Reply-To: <554495.rc3817225605@nixpkgs.nixlore.dev>
References: <554495@nixpkgs.nixlore.dev> <554495.rc3817225605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554495#discussion_r3821519155
X-GitHub-Login: eveeifyeve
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

> I asked in the hyphanet IRC and there is a “upload/download from the filesystem” option which I don’t think works with DynamicUser=.

Well, try it in a test?? so you can see if it works.
