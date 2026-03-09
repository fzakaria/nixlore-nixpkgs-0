From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-studio: Refactor files to handle new API
Date: Mon, 09 Mar 2026 17:15:16 +0000
Message-ID: <497513.rc2906842640@nixpkgs.nixlore.dev>
In-Reply-To: <497513.patch.f31788b40bd4@nixpkgs.nixlore.dev>
References: <497513@nixpkgs.nixlore.dev> <497513.patch.f31788b40bd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497513#discussion_r2906842640
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/android-studio/common.nix b/pkgs/applications/editors/android-studio/common.nix
> @@ -88,7 +89,7 @@ let
>      inherit version;
>  
>      src = fetchurl {
> -      url = "https://dl.google.com/dl/android/studio/ide-zips/${version}/${filename}";
> +      url = url;

`inherit url`
