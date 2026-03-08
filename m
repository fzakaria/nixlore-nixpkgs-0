From: "yihanwu1024" <yihanwu1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-studio: Refactor files to handle new API
Date: Sun, 08 Mar 2026 20:37:21 +0000
Message-ID: <497513.rc2902388490@nixpkgs.nixlore.dev>
In-Reply-To: <497513.rc2899959186@nixpkgs.nixlore.dev>
References: <497513@nixpkgs.nixlore.dev> <497513.rc2899959186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497513#discussion_r2902388490
X-GitHub-Login: yihanwu1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/android-studio/default.nix b/pkgs/applications/editors/android-studio/default.nix
> @@ -16,16 +16,19 @@ let
>        inherit tiling_wm;
>      };
>    stableVersion = {
> -    version = "2025.2.3.9"; # "Android Studio Otter 3 Feature Drop | 2025.2.3"
> -    sha256Hash = "sha256-mG6myss22nI/LIVQzM19jNPouLe7JEbTqL85u6+Rq8E=";
> +    version = "2025.3.2.6"; # "Android Studio Panda 2 | 2025.3.2"
> +    sha256Hash = "sha256-MpQtjNdogZLPPNB78oL7EgA1ub2bVubxPFVA5tOYB+k=";
> +    url = "https://edgedl.me.gvt1.com/android/studio/ide-zips/2025.3.2.6/android-studio-panda2-linux.tar.gz";

I think it is best in everyone's interest to stick to one paradigm. Maybe let the maintainers vote.

My argument is simple: we cannot rely on this particular URL format. It is not a documented API. If the API is documented I would choose templating just like you.
