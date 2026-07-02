From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] hypr*: Enable separateDebugInfo
Date: Thu, 02 Jul 2026 17:10:04 +0000
Message-ID: <537866.rc3514882933@nixpkgs.nixlore.dev>
In-Reply-To: <537866.patch.05f71f7de4f4@nixpkgs.nixlore.dev>
References: <537866@nixpkgs.nixlore.dev> <537866.patch.05f71f7de4f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537866#discussion_r3514882933
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprcursor/package.nix b/pkgs/by-name/hy/hyprcursor/package.nix
> @@ -43,6 +43,9 @@ gcc15Stdenv.mkDerivation (finalAttrs: {
>      "lib"
>    ];
>  
> +  cmakeBuildType = "RelWithDebInfo";

Ahhh CPP, where you have this weird combination of release builds with debug info.....
