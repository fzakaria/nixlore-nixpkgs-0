From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nim: huge refactor of versioning
Date: Wed, 14 Jan 2026 00:34:04 +0000
Message-ID: <461756.rc2688547005@nixpkgs.nixlore.dev>
In-Reply-To: <461756.rc2686301981@nixpkgs.nixlore.dev>
References: <461756@nixpkgs.nixlore.dev> <461756.rc2686301981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461756#discussion_r2688547005
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-nim-package.nix b/pkgs/build-support/build-nim-package.nix
> @@ -16,6 +14,15 @@ let
> [...]
>      enableParallelBuilding = true;
>      doCheck = true;
> +
> +    nativeBuildInputs = [
> +      nim
> +    ];
> +
> +    buildInputs = [

I am not too sure if `depsBuildBuild` is needed, because it works fine with `buildInputs`.
