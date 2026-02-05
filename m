From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hello-cpp: set pname, version=0.0.1
Date: Thu, 05 Feb 2026 21:20:13 +0000
Message-ID: <487344.rc2771207752@nixpkgs.nixlore.dev>
In-Reply-To: <487344.patch.997556c11ac6@nixpkgs.nixlore.dev>
References: <487344@nixpkgs.nixlore.dev> <487344.patch.997556c11ac6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487344#discussion_r2771207752
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/hello-cpp/package.nix b/pkgs/by-name/he/hello-cpp/package.nix
> @@ -6,7 +6,8 @@
>  }:
>  
>  stdenv.mkDerivation {
> -  name = "hello-cpp";
> +  pname = "hello-cpp";
> +  version = "0.0.1";

For nixpkgs internal packages we started using `lib.trivial.version` as version.


```suggestion
  version = lib.trivial.version;
```
