From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unixtools: set licenses
Date: Tue, 11 Aug 2026 19:11:27 +0000
Message-ID: <550609.rc3760953113@nixpkgs.nixlore.dev>
In-Reply-To: <550609.r4909788401@nixpkgs.nixlore.dev>
References: <550609@nixpkgs.nixlore.dev> <550609.r4909788401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550609#discussion_r3760953113
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/by-name/ad/adv_cmds/package.nix b/pkgs/os-specific/darwin/by-name/ad/adv_cmds/package.nix
> @@ -95,7 +95,7 @@ mkAppleDerivation {
>  
>    meta = {
>      description = "Advanced commands package for Darwin";
> -    license = [
> +    license = lib.licenses.AND [
>        lib.licenses.apsl10
>        lib.licenses.apsl20

```suggestion
      lib.licenses.apple-psl10
      lib.licenses.apple-psl20
```
While I was looking into this, I noticed that these license expressions are deprecated ([source](https://github.com/NixOS/nixpkgs/blob/dc8201e0fb3514746414b3c7de04c48927978721/lib/licenses/licenses.nix#L1743-L1754)).
