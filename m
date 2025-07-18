From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mesa: 25.1.7 -> 25.2.0
Date: Fri, 18 Jul 2025 08:45:43 +0000
Message-ID: <425843.rc2215439507@nixpkgs.nixlore.dev>
In-Reply-To: <425843.patch.599ddd2b7933@nixpkgs.nixlore.dev>
References: <425843@nixpkgs.nixlore.dev> <425843.patch.599ddd2b7933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425843#discussion_r2215439507
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
> @@ -829,7 +829,6 @@ self: super:
>    });
>  
>    xf86videovmware = super.xf86videovmware.overrideAttrs (attrs: {
> -    buildInputs = attrs.buildInputs ++ [ mesa ];

Why this change? Gallium? Could be noted in commit message.
