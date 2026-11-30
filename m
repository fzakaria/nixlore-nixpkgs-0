From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hp-unified-linux-driver: add passthru for sane
Date: Mon, 30 Nov 2026 09:39:20 +0000
Message-ID: <595480.rc4737277109@nixpkgs.nixlore.dev>
In-Reply-To: <595480.patch.b0f8f0c22a03@nixpkgs.nixlore.dev>
References: <595480@nixpkgs.nixlore.dev> <595480.patch.b0f8f0c22a03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595480#discussion_r4737277109
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hp/hp-unified-linux-driver/package.nix b/pkgs/by-name/hp/hp-unified-linux-driver/package.nix
> @@ -137,6 +137,8 @@ stdenv.mkDerivation {
>      "smfpnetdiscovery"
>    ];
>  
> +  passthru.saneBackendNames = [ "smfp" ];

That seems wrong?
