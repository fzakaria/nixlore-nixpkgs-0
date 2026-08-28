From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yarn-berry: 4.14.1 -> 4.18.0
Date: Fri, 28 Aug 2026 12:41:04 +0000
Message-ID: <555729.rc3880637546@nixpkgs.nixlore.dev>
In-Reply-To: <555729.rc3879278467@nixpkgs.nixlore.dev>
References: <555729@nixpkgs.nixlore.dev> <555729.rc3879278467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555729#discussion_r3880637546
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/eas-cli/yarn-fix.patch b/pkgs/by-name/ea/eas-cli/yarn-fix.patch
> @@ -15,6 +15,6 @@ diff --git a/yarn.lock b/yarn.lock
>   
>   __metadata:
>  -  version: 8
> -+  version: 9
> ++  version: YARN_LOCKFILE_VERSION_PLACEHOLDER
>     cacheKey: 10c0
> - 
> +

Fixed. Thanks!
