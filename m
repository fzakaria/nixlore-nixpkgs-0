From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] taskwarrior{2,3}: misc small changes
Date: Mon, 19 Oct 2026 12:51:24 +0000
Message-ID: <575978.rc4314014834@nixpkgs.nixlore.dev>
In-Reply-To: <575978.patch.909f91444095@nixpkgs.nixlore.dev>
References: <575978@nixpkgs.nixlore.dev> <575978.patch.909f91444095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575978#discussion_r4314014834
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/taskwarrior3/package.nix b/pkgs/by-name/ta/taskwarrior3/package.nix
> @@ -20,6 +20,7 @@
>  
>    # nativeCheckInputs
>    python3,
> +  libfaketime,

The commit message mentions that this makes it possible to not skip a test, yet the same commit doesn't unskip any test. Please explain.
