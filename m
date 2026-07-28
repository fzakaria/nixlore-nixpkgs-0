From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3packages.emmiai-noether: fix build
Date: Tue, 28 Jul 2026 12:34:32 +0000
Message-ID: <546644.rc3665516437@nixpkgs.nixlore.dev>
In-Reply-To: <546644.patch.31b5b6cabe09@nixpkgs.nixlore.dev>
References: <546644@nixpkgs.nixlore.dev> <546644.patch.31b5b6cabe09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546644#discussion_r3665516437
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/emmiai-noether/default.nix b/pkgs/development/python-modules/emmiai-noether/default.nix
> @@ -44,6 +45,14 @@ buildPythonPackage (finalAttrs: {
>      hash = "sha256-ySQxI0n4mPKio7tlRkRRdSq/ieIigznur2CZhJfbyLs=";
>    };
>  
> +  patches = [

```suggestion
  patches = [
    # <LINK TO PR>
    # TODO: remove when updating to the next release
```
Or something like this.
