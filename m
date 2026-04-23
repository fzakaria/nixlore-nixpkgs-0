From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ucblogo: 6.2.4 -> 6.2.5
Date: Thu, 23 Apr 2026 06:05:06 +0000
Message-ID: <512642.rc3128667423@nixpkgs.nixlore.dev>
In-Reply-To: <512642.rc3128662204@nixpkgs.nixlore.dev>
References: <512642@nixpkgs.nixlore.dev> <512642.rc3128662204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512642#discussion_r3128667423
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uc/ucblogo/package.nix b/pkgs/by-name/uc/ucblogo/package.nix
> @@ -12,13 +12,13 @@
> [...]
> +  version = "6.2.5";
>  
>    src = fetchFromGitHub {
>      owner = "jrincayc";
>      repo = "ucblogo-code";
> -    rev = "ca23b30a62eaaf03ea203ae71d00dc45a046514e";
> -    hash = "sha256-BVNKkT0YUqI/z5W6Y/u3WbrHmaw7Z165vFt/mlzjd+8=";
> +    rev = "a0215433f07384e4c42fe247525867f11e6f32f7";

This would make updating this package in the future much easier. Would you mind changing this as well?
