From: "danberdev" <danberdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hp-unified-linux-driver: add passthru for sane
Date: Mon, 30 Nov 2026 09:42:07 +0000
Message-ID: <595480.rc4737305507@nixpkgs.nixlore.dev>
In-Reply-To: <595480.rc4737277109@nixpkgs.nixlore.dev>
References: <595480@nixpkgs.nixlore.dev> <595480.rc4737277109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595480#discussion_r4737305507
X-GitHub-Login: danberdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hp/hp-unified-linux-driver/package.nix b/pkgs/by-name/hp/hp-unified-linux-driver/package.nix
> @@ -137,6 +137,8 @@ stdenv.mkDerivation {
>      "smfpnetdiscovery"
>    ];
>  
> +  passthru.saneBackendNames = [ "smfp" ];

No, I maintain this package and I've specifically checked, that everything scans correctly.

I own a funny HP printer, MFP 135r, that is actually a Samsung. HP rebranded their printer business after bying, but left all the underlying code the same, so it reuses the same drivers as Samsung printers, and even the names match. Only the commercial names differ :).
