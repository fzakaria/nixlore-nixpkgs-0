From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linphonePackages.mediastreamer2: add libsm to propagatedBuildInputs
Date: Sun, 28 Jun 2026 14:50:06 +0000
Message-ID: <536307.rc3488055763@nixpkgs.nixlore.dev>
In-Reply-To: <536307.patch.93263c0068f2@nixpkgs.nixlore.dev>
References: <536307@nixpkgs.nixlore.dev> <536307.patch.93263c0068f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536307#discussion_r3488055763
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/linphone/mediastreamer2/default.nix b/pkgs/applications/networking/instant-messengers/linphone/mediastreamer2/default.nix
> @@ -47,6 +49,8 @@ mkLinphoneDerivation (finalAttrs: {
>  
>      ffmpeg_4
>      glew
> +    libice

Looks like you don't need to add `libice` explicitly here since it's already defined in `libsm`'s `propagatedBuildInputs`
