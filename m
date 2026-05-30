From: "ozturkkl" <ozturkkl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] framework-control: init at 0.5.2
Date: Sat, 30 May 2026 20:21:35 +0000
Message-ID: <499988.rc3329262399@nixpkgs.nixlore.dev>
In-Reply-To: <499988.rc3134615002@nixpkgs.nixlore.dev>
References: <499988@nixpkgs.nixlore.dev> <499988.rc3134615002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499988#discussion_r3329262399
X-GitHub-Login: ozturkkl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/framework-control/package.nix b/pkgs/by-name/fr/framework-control/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +  pname = "framework-control";
> +  version = "0.5.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "ozturkkl";
> +    repo = "framework-control";
> +    tag = finalAttrs.version;
> +    hash = "sha256-xXysqKwHYD5jfbiYddeckj2BE349CYeD20to1BF8jFs=";

@SuperSandro2000  Thanks for flagging that. It's now updated. Sorry for the long delay. I had life stuff in the works. 

The PR now says It says "one workflow is awaiting approval" and I'm not sure how to proceed. I'd like to merge this sooner than later and be done with it
