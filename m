From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-mockery{,_2}: use buildGo127Module
Date: Fri, 25 Sep 2026 09:54:25 +0000
Message-ID: <565040.rc4103344141@nixpkgs.nixlore.dev>
In-Reply-To: <565040.patch.75040c69546d@nixpkgs.nixlore.dev>
References: <565040@nixpkgs.nixlore.dev> <565040.patch.75040c69546d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565040#discussion_r4103344141
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-mockery_2/package.nix b/pkgs/by-name/go/go-mockery_2/package.nix
> @@ -1,14 +1,17 @@
> [...]
>    fetchFromGitHub,
> -  versionCheckHook,
> +  getent,
>    go-task,
>    gotestsum,
> -  getent,
> +  lib,
> +  versionCheckHook,

This did not need re-ordering.

If you're going to make a change please remove the un-used `getent`
