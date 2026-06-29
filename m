From: "untio11" <untio11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pulumi: 3.192.0 -> 3.253.0
Date: Mon, 29 Jun 2026 15:24:05 +0000
Message-ID: <536699.rc3492810508@nixpkgs.nixlore.dev>
In-Reply-To: <536699.patch.00b024aca8b2@nixpkgs.nixlore.dev>
References: <536699@nixpkgs.nixlore.dev> <536699.patch.00b024aca8b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536699#discussion_r3492810508
X-GitHub-Login: untio11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-nodejs/package.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-nodejs/package.nix
> @@ -23,8 +23,10 @@ buildGoModule (finalAttrs: {
>    checkFlags = [
>      "-skip=^${
>        lib.concatStringsSep "$|^" [
> -        "TestLanguage"
>          "TestGetProgramDependencies"
> +        "TestLanguageTSC"
> +        "TestLanguageTSNode"
> +        "TestLanguageBun"

Similar situation here: 
- https://github.com/pulumi/pulumi/pull/21705
- https://github.com/pulumi/pulumi/pull/22049/changes#diff-bf111ae26b96b69c4c1cba8a7617f91eedf531040b2fae5e4e5c3e1bfcd003f5
