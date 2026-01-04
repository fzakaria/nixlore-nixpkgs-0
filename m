From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] badgemagic: init
Date: Sun, 04 Jan 2026 17:05:55 +0000
Message-ID: <476781.rc2659799495@nixpkgs.nixlore.dev>
In-Reply-To: <476781.rc2659525733@nixpkgs.nixlore.dev>
References: <476781@nixpkgs.nixlore.dev> <476781.rc2659525733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476781#discussion_r2659799495
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/badgemagic-app/package.nix b/pkgs/by-name/ba/badgemagic-app/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    hash = "sha256-zQ7ajVHueyCJP2n81dogM5YytxOoJ/hJt/qYbmw64e0=";
> +  };
> +in
> +flutter338.buildFlutterApplication {
> +  pname = "badgemagic-app";
> +  inherit version src;
> +
> +  autoPubspecLock = ./pubspec.lock;

Is there a doc on how to do this? I couldn't find it, I followed the docs that exist on flutter applications @qzylinra
