From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unixtools: set licenses
Date: Tue, 11 Aug 2026 19:54:56 +0000
Message-ID: <550609.rc3761245930@nixpkgs.nixlore.dev>
In-Reply-To: <550609.r4909788401@nixpkgs.nixlore.dev>
References: <550609@nixpkgs.nixlore.dev> <550609.r4909788401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550609#discussion_r3761245930
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/by-name/ba/basic_cmds/package.nix b/pkgs/os-specific/darwin/by-name/ba/basic_cmds/package.nix
> @@ -12,7 +12,7 @@ mkAppleDerivation {
>  
>    meta = {
>      description = "Basic commands for Darwin";
> -    license = [
> +    license = lib.licenses.AND [
>        lib.licenses.isc
>        lib.licenses.bsd3
>      ];

```suggestion
    license = lib.licenses.bsd3;
```
[mesg](https://github.com/apple-oss-distributions/basic_cmds/blob/c8ca3d0842a5f1376579af96c233e4ad9d58f023/mesg/mesg.c#L1-L35) and [write](https://github.com/apple-oss-distributions/basic_cmds/blob/c8ca3d0842a5f1376579af96c233e4ad9d58f023/write/write.c#L1-L33) are both BSD3 licensed.
