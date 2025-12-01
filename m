From: "juliadin" <juliadin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mvoice: init at 0-unstable-2025-09-19
Date: Mon, 01 Dec 2025 12:57:53 +0000
Message-ID: <466777.rc2576977977@nixpkgs.nixlore.dev>
In-Reply-To: <466777.rc2576712993@nixpkgs.nixlore.dev>
References: <466777@nixpkgs.nixlore.dev> <466777.rc2576712993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466777#discussion_r2576977977
X-GitHub-Login: juliadin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mv/mvoice/package.nix b/pkgs/by-name/mv/mvoice/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +    "USE44100=false"
> +    "USE_DHT=true"
> +  ];
> +
> +  meta = with lib; {
> +    description = "M17 digital voice gateway and module for voice and data modes";
> +    homepage = "https://github.com/n7tae/mvoice";
> +    license = licenses.gpl3Plus;

You are totally right, I missed that. but I am also a bit confused because the author hosts several headers in the repo by themselves and third parties under different licences. I guess the LICENSE file is still authoritative for what we need to put here?
