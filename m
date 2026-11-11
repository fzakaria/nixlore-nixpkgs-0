From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql*: switch back to upstream tags
Date: Wed, 11 Nov 2026 08:33:38 +0000
Message-ID: <586603.rc4535642757@nixpkgs.nixlore.dev>
In-Reply-To: <586603.rc4535587160@nixpkgs.nixlore.dev>
References: <586603@nixpkgs.nixlore.dev> <586603.rc4535587160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586603#discussion_r4535642757
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/14.nix b/pkgs/servers/sql/postgresql/14.nix
> @@ -1,6 +1,6 @@
>  {
>    version = "14.25";
> -  rev = "9adcf5f8847e0f485a390b1d3ea40688068d71bd";
> +  rev = "REL_14_25";

Good point, fixed.
