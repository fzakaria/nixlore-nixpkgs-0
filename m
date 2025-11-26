From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidrome: 0.58.0 -> 0.58.5
Date: Wed, 26 Nov 2025 11:55:26 +0000
Message-ID: <460795.rc2564700033@nixpkgs.nixlore.dev>
In-Reply-To: <460795.patch.0af070779e15@nixpkgs.nixlore.dev>
References: <460795@nixpkgs.nixlore.dev> <460795.patch.0af070779e15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460795#discussion_r2564700033
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/navidrome/package.nix b/pkgs/by-name/na/navidrome/package.nix
> @@ -1,10 +1,11 @@
>  {
> -  buildGo124Module,
> +  buildGoModule,
> +  go,

No longer required.

`versionCheckHook` also integrates nicely here.
