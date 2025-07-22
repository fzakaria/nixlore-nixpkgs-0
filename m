From: "Andrew15-5" <Andrew15-5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lf: 35 -> 36
Date: Tue, 22 Jul 2025 16:36:27 +0000
Message-ID: <427432.rc2223153926@nixpkgs.nixlore.dev>
In-Reply-To: <427432.rc2222748296@nixpkgs.nixlore.dev>
References: <427432@nixpkgs.nixlore.dev> <427432.rc2222748296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427432#discussion_r2223153926
X-GitHub-Login: Andrew15-5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lf/lf/package.nix b/pkgs/by-name/lf/lf/package.nix
> @@ -8,16 +8,16 @@
> [...]
>    pname = "lf";
> -  version = "35";
> +  version = "36";
>  
>    src = fetchFromGitHub {
>      owner = "gokcehan";
>      repo = "lf";
>      rev = "r${version}";

I agree with `tag` (not sure why `rev` works too), but as to `finalAttrs`, I think https://github.com/NixOS/nixpkgs/issues/310373 is right about hash not being updated (and mismatched hash is not always detected), so I don't see any reason why you would use `finalAttrs`.
