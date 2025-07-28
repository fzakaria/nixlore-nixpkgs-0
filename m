From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/waydroid-script: init
Date: Mon, 28 Jul 2025 07:14:25 +0000
Message-ID: <428862.rc2235018136@nixpkgs.nixlore.dev>
In-Reply-To: <428862.rc2234028744@nixpkgs.nixlore.dev>
References: <428862@nixpkgs.nixlore.dev> <428862.rc2234028744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428862#discussion_r2235018136
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waydroid-script/package.nix b/pkgs/by-name/wa/waydroid-script/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +      ps:
> +      (with ps; [
> +        tqdm
> +        requests
> +        inquirerpy
> +      ])
> +    ))
> +    waydroid

The script directly uses waydroid doesn't it?
