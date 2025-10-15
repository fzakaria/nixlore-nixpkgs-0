From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] piliplus: 1.1.4.4 -> 1.1.4.10
Date: Wed, 15 Oct 2025 23:36:23 +0000
Message-ID: <450534.rc2434213786@nixpkgs.nixlore.dev>
In-Reply-To: <450534.patch.0c8ced8a7372@nixpkgs.nixlore.dev>
References: <450534@nixpkgs.nixlore.dev> <450534.patch.0c8ced8a7372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450534#discussion_r2434213786
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/piliplus/package.nix b/pkgs/by-name/pi/piliplus/package.nix
> @@ -2,103 +2,98 @@
> [...]
>  
>  let
> -  version = "1.1.4.4";
> -  rev = "f0f52246777f2640025048f561e908cf1d3c3ead";
> +  version = "1.1.4.8";
> +  rev = "6ef9a24ed109d251eee4b0e4d6ed10932d90ef9d";
> +  revCount = "4176"; # this line is matched by regexp in update.rb
> +  commitDate = "1759647826"; # this line is matched by regexp in update.rb

I would highly recommend replacing those values with placeholders to simplify the update script greately.
