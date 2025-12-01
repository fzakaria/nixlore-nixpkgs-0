From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mvoice: init at 0-unstable-2025-09-19
Date: Mon, 01 Dec 2025 13:38:35 +0000
Message-ID: <466777.rc2577113468@nixpkgs.nixlore.dev>
In-Reply-To: <466777.rc2576712993@nixpkgs.nixlore.dev>
References: <466777@nixpkgs.nixlore.dev> <466777.rc2576712993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466777#discussion_r2577113468
X-GitHub-Login: GrimmTheShrimp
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

We could do `license = [ lib.licenses.gpl2Only lib.licenses.gpl3Plus ];` if some source files say gpl 3+
