From: "c2fc2f" <c2fc2f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyphanet: rename from freenet
Date: Wed, 02 Sep 2026 06:38:00 +0000
Message-ID: <554495.rc3911406090@nixpkgs.nixlore.dev>
In-Reply-To: <554495.rc3872073621@nixpkgs.nixlore.dev>
References: <554495@nixpkgs.nixlore.dev> <554495.rc3872073621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554495#discussion_r3911406090
X-GitHub-Login: c2fc2f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -466,7 +466,7 @@ in
>        datadog = 76;
>        lighttpd = 77;
>        lightdm = 78;
> -      freenet = 79;
> +      hyphanet = 79;

> I could also mention the rename if that is important.

I think it would be helpful to mention this so we have a record of which module required it. And even if, one day, we have to reverse the process and revert to using a static ID (if absolutely necessary), it will be clearer to reuse the one that was already used.

Something like this:
```nix
# hyphanet = 79; was before freenet and dynamically allocated as of 2026-08-27
```
