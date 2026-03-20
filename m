From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] commet-chat: init at 0.4.2+hotfix.2
Date: Fri, 20 Mar 2026 01:32:32 +0000
Message-ID: <491888.rc2963543621@nixpkgs.nixlore.dev>
In-Reply-To: <491888.rc2959603259@nixpkgs.nixlore.dev>
References: <491888@nixpkgs.nixlore.dev> <491888.rc2959603259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491888#discussion_r2963543621
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/commet-chat/package.nix b/pkgs/by-name/co/commet-chat/package.nix
> @@ -0,0 +1,161 @@
> [...]
> +    libdrm
> +  ];
> +  libwebrtc = fetchzip {
> +    url = "https://github.com/flutter-webrtc/flutter-webrtc/releases/download/v1.2.1/libwebrtc.zip";
> +    sha256 = "sha256-i4LRG44f//SDIOl072yZavkYoTZdiydPZndeOm6/fBM=";
> +  };
> +in
> +flutter341.buildFlutterApplication rec {

need rebase to master
