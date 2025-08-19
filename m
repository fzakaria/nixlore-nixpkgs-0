From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] decent-sampler: 1.12.14 -> 1.13.5, add kaptcha0 as maintainer
Date: Tue, 19 Aug 2025 04:46:12 +0000
Message-ID: <434901.rc2284046629@nixpkgs.nixlore.dev>
In-Reply-To: <434901.patch.a25676b5795d@nixpkgs.nixlore.dev>
References: <434901@nixpkgs.nixlore.dev> <434901.patch.a25676b5795d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434901#discussion_r2284046629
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

adding yourself to a package/module maintainers should be a separate commit (within this PR, not in a new PR), as it's functionally unrelated to the update
