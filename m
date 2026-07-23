From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Immich module improvements
Date: Thu, 23 Jul 2026 22:32:04 +0000
Message-ID: <545003.rc3641801384@nixpkgs.nixlore.dev>
In-Reply-To: <545003.patch.a2030ec731ab@nixpkgs.nixlore.dev>
References: <545003@nixpkgs.nixlore.dev> <545003.patch.a2030ec731ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545003#discussion_r3641801384
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
> @@ -42,8 +42,9 @@ let
>      RestrictNamespaces = true;
>      RestrictRealtime = true;
>      RestrictSUIDSGID = true;
> -    UMask = "0077";
> +    UMask = "0027"; # Relaxed slightly from 0077 to allow group read access

you don't need to include historical context in comments, they should describe what the reader is looking at in the present
