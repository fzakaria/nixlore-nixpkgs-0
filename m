From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: init strings.join
Date: Fri, 26 Sep 2025 10:23:41 +0000
Message-ID: <446278.rc2381856906@nixpkgs.nixlore.dev>
In-Reply-To: <446278.patch.b37ac6a920b2@nixpkgs.nixlore.dev>
References: <446278@nixpkgs.nixlore.dev> <446278.patch.b37ac6a920b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446278#discussion_r2381856906
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
> @@ -435,6 +435,15 @@ runTests {
>  
>    # STRINGS
>  
> +  testJoin = {
> +    expr = concatStringsSep "," [

```suggestion
    expr = join "," [
```
