From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bilibili: build from source
Date: Sun, 15 Feb 2026 14:35:21 +0000
Message-ID: <490383.rc2809409697@nixpkgs.nixlore.dev>
In-Reply-To: <490383.patch.9579bf739971@nixpkgs.nixlore.dev>
References: <490383@nixpkgs.nixlore.dev> <490383.patch.9579bf739971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490383#discussion_r2809409697
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bilibili/package.nix b/pkgs/by-name/bi/bilibili/package.nix
> @@ -74,4 +186,4 @@ stdenv.mkDerivation {
>      sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];

Is this still true given you're now building from source, or is there still binary/native code in this build process somewhere?
