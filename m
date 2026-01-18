From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plezy: init at 1.14.1
Date: Sun, 18 Jan 2026 00:32:09 +0000
Message-ID: <480884.rc2701890337@nixpkgs.nixlore.dev>
In-Reply-To: <480884.rc2701828465@nixpkgs.nixlore.dev>
References: <480884@nixpkgs.nixlore.dev> <480884.rc2701828465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480884#discussion_r2701890337
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plezy/package.nix b/pkgs/by-name/pl/plezy/package.nix
> @@ -0,0 +1,149 @@
> [...]
> +  imagemagick,
> +}:
> +
> +let
> +  libwebrtc = fetchzip {
> +    url = "https://github.com/flutter-webrtc/flutter-webrtc/releases/download/v1.2.1/libwebrtc.zip";
> +    hash = "sha256-i4LRG44f//SDIOl072yZavkYoTZdiydPZndeOm6/fBM=";
> +  };

maybe they expect different versions of flutter-webrtc. maybe leave building libwebrtc from source as a future work
