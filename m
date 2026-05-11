From: "benbot" <benbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] odin: makes symlinks for wgpu-native library where odin expects and updates license to zlib
Date: Mon, 11 May 2026 14:17:03 +0000
Message-ID: <518950.rc3219610674@nixpkgs.nixlore.dev>
In-Reply-To: <518950.rc3217068952@nixpkgs.nixlore.dev>
References: <518950@nixpkgs.nixlore.dev> <518950.rc3217068952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518950#discussion_r3219610674
X-GitHub-Login: benbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/od/odin/package.nix b/pkgs/by-name/od/odin/package.nix
> @@ -5,6 +5,8 @@
>    makeBinaryWrapper,
>    which,
>    nix-update-script,
> +  wgpu-native,
> +  useWgpu ? false,

I have it off by default mostly bc... if nobody added it until me a year and a half ago (https://github.com/NixOS/nixpkgs/pull/365445), then me again right now, I'm not sure how much desire there is for it :sweat_smile: . And now partly to avoid building the newer version of wgpu when someone just wants to pull in odin.
