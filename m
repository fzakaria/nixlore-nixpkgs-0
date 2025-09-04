From: "tsheinen" <tsheinen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] irtt: init at 0.9.1
Date: Thu, 04 Sep 2025 14:14:11 +0000
Message-ID: <440150.rc2322339585@nixpkgs.nixlore.dev>
In-Reply-To: <440150.rc2322299622@nixpkgs.nixlore.dev>
References: <440150@nixpkgs.nixlore.dev> <440150.rc2322299622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440150#discussion_r2322339585
X-GitHub-Login: tsheinen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ir/irtt/package.nix b/pkgs/by-name/ir/irtt/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-Mxdvb1d44dag1/jKjSVAzqYBed/lylyamgwQwj9THl4=";
> +
> +  meta = {
> +    description = "Measures round-trip time, one-way delay and other metrics using UDP";
> +    homepage = "https://github.com/heistp/irtt";
> +    license = lib.licenses.gpl2Plus;

thanks! I was looking at https://github.com/heistp/irtt/blob/master/LICENSE#L299 which is a bit vague -- May I ask where we would usually expect to see "later versions of GPL are permitted" in gpl 2?
