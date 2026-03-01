From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hare,harec: 0.24.2 -> 0.26.0
Date: Sun, 01 Mar 2026 10:56:21 +0000
Message-ID: <491489.rc2868824059@nixpkgs.nixlore.dev>
In-Reply-To: <491489.patch.450bc4b33978@nixpkgs.nixlore.dev>
References: <491489@nixpkgs.nixlore.dev> <491489.patch.450bc4b33978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491489#discussion_r2868824059
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hare/002-dont-build-haredoc.patch b/pkgs/by-name/ha/hare/002-dont-build-haredoc.patch
> @@ -1,43 +1,47 @@
> [...]
> +-all: $(BINOUT)/hare-configured $(BINOUT)/haredoc docs
> ++all: $(BINOUT)/hare-configured docs
>   
>   HARE_DEFINES = \
>   	-D PLATFORM:str='"$(PLATFORM)"' \
> -@@ -79,11 +79,10 @@ docs: \
> +@@ -85,11 +85,10 @@ docs: \
>   	docs/haredoc.1 \

docs/haredoc.1 needs to be removed as well.
