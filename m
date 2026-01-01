From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluesky-pds: fix build error
Date: Thu, 01 Jan 2026 12:20:11 +0000
Message-ID: <475870.rc2656320863@nixpkgs.nixlore.dev>
In-Reply-To: <475870.patch.936bbe421f02@nixpkgs.nixlore.dev>
References: <475870@nixpkgs.nixlore.dev> <475870.patch.936bbe421f02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475870#discussion_r2656320863
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/bluesky-pds/package.nix b/pkgs/by-name/bl/bluesky-pds/package.nix
> @@ -18,6 +18,7 @@
>  }:
>  
>  let
> +  nodejs = nodejs_22;

Please document the reason 😭
