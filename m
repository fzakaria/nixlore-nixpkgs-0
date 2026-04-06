From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] various: fix update scripts
Date: Mon, 06 Apr 2026 02:10:26 +0000
Message-ID: <464656.rc3037677270@nixpkgs.nixlore.dev>
In-Reply-To: <464656.rc2557444234@nixpkgs.nixlore.dev>
References: <464656@nixpkgs.nixlore.dev> <464656.rc2557444234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464656#discussion_r3037677270
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/android-studio/update.sh b/pkgs/applications/editors/android-studio/update.sh
> @@ -61,7 +61,7 @@ else
>              beta|canary|stable)
>                  updateChannel "$1" ;;
>              *)
> -                echo "unknown channel: $1" && exit 1 ;;
> +                echo "unknown channel: $1" && exit 0 ;;

We need to, fixed the URL in the latest commit.
