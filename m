From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] decent-sampler: 1.12.14 -> 1.13.5, add kaptcha0 as maintainer
Date: Tue, 19 Aug 2025 07:06:05 +0000
Message-ID: <434901.rc2284329404@nixpkgs.nixlore.dev>
In-Reply-To: <434901.rc2284046629@nixpkgs.nixlore.dev>
References: <434901@nixpkgs.nixlore.dev> <434901.rc2284046629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434901#discussion_r2284329404
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/decent-sampler/package.nix b/pkgs/by-name/de/decent-sampler/package.nix
> @@ -96,6 +97,7 @@ buildFHSEnv {
>      maintainers = with maintainers; [
>        adam248
>        chewblacka
> +      kaptcha0

you did not?.. there should be three commits (the following are not titles):
1. new maintainer entry
2. add yourself to package maintainers
3. version bump

The exact order can be arbitrary, as long as you populate `lib.maintainers` before adopting the package
