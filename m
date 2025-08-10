From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] capnproto: fix fibers on static builds
Date: Sun, 10 Aug 2025 11:25:06 +0000
Message-ID: <432323.rc2265239060@nixpkgs.nixlore.dev>
In-Reply-To: <432323.rc2265167518@nixpkgs.nixlore.dev>
References: <432323@nixpkgs.nixlore.dev> <432323.rc2265167518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432323#discussion_r2265239060
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/capnproto/package.nix b/pkgs/by-name/ca/capnproto/package.nix
> @@ -55,6 +62,7 @@ clangStdenv.mkDerivation rec {
>  
>    cmakeFlags = [
>      (lib.cmakeBool "BUILD_SHARED_LIBS" true)
> +    (lib.cmakeBool "WITH_FIBERS" true)

done
