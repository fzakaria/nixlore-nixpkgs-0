From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oversteer: fix changelog url
Date: Thu, 30 Apr 2026 08:27:25 +0000
Message-ID: <515000.rc3166599098@nixpkgs.nixlore.dev>
In-Reply-To: <515000.rc3166597538@nixpkgs.nixlore.dev>
References: <515000@nixpkgs.nixlore.dev> <515000.rc3166597538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515000#discussion_r3166599098
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ov/oversteer/package.nix b/pkgs/by-name/ov/oversteer/package.nix
> @@ -34,7 +34,7 @@ let
>      ]
>    );
>  
> -  version = "0.8.3";
> +  version = "v0.8.3";

Normally `version` is not prefixed with `v`, so please consider updating the changelog URL instead.
