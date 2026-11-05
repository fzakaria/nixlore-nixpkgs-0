From: "arntanguy" <arntanguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] magnum: init magnum graphics engine and plugins
Date: Thu, 05 Nov 2026 21:03:36 +0000
Message-ID: <583190.rc4486037350@nixpkgs.nixlore.dev>
In-Reply-To: <583190.patch.bb77654cdb91@nixpkgs.nixlore.dev>
References: <583190@nixpkgs.nixlore.dev> <583190.patch.bb77654cdb91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583190#discussion_r4486037350
X-GitHub-Login: arntanguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yo/yoga/package.nix b/pkgs/by-name/yo/yoga/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  cmakeFlags = [
> +    "-DCMAKE_CXX_FLAGS=-Wno-error=array-bounds"
> +  ];
> +
> +  doCheck = true;
> +
> +  meta = with lib; {

Here too
