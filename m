From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxguitar: build from source, add darwin support, update to 2.0.1
Date: Wed, 05 Nov 2025 07:42:39 +0000
Message-ID: <458083.rc2493359947@nixpkgs.nixlore.dev>
In-Reply-To: <458083.rc2493198039@nixpkgs.nixlore.dev>
References: <458083@nixpkgs.nixlore.dev> <458083.rc2493198039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458083#discussion_r2493359947
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuxguitar/package.nix b/pkgs/by-name/tu/tuxguitar/package.nix
> @@ -1,70 +1,262 @@
> [...]
> +    CoreAudio
> +    CoreFoundation
>    ];
>  
> -  dontWrapGApps = true;
> +  dontWrapQtApps = true;
> +
> +  dontWrapGApps = stdenv.hostPlatform.isLinux;

I will try
