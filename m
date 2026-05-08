From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openapv: 0.2.1.2 -> 0.2.1.3
Date: Fri, 08 May 2026 19:20:03 +0000
Message-ID: <514552.rc3210835514@nixpkgs.nixlore.dev>
In-Reply-To: <514552.rc3210781369@nixpkgs.nixlore.dev>
References: <514552@nixpkgs.nixlore.dev> <514552.rc3210781369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514552#discussion_r3210835514
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openapv/package.nix b/pkgs/by-name/op/openapv/package.nix
> @@ -12,13 +12,13 @@ let
> [...]
>    pname = "openapv";
> -  version = "0.2.1.2";
> +  version = "0.2.1.3-fix";
>  
>    src = fetchFromGitHub {
>      owner = "AcademySoftwareFoundation";
>      repo = "openapv";
>      tag = "v${finalAttrs.version}";

Oh good point, I didn't realize there was also a `v0.2.1.3` tag. I think I still prefer my suggestion though, given that they only made a GitHub release for one and not the other.
