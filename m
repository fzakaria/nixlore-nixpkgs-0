From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.types.submoduleWith: add onlyDefinesConfig parameter
Date: Sun, 14 Sep 2025 15:53:38 +0000
Message-ID: <437972.rc2347407770@nixpkgs.nixlore.dev>
In-Reply-To: <437972.rc2311861254@nixpkgs.nixlore.dev>
References: <437972@nixpkgs.nixlore.dev> <437972.rc2311861254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437972#discussion_r2347407770
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/modules/declare-submoduleWith-onlydefinesconfig.nix b/lib/tests/modules/declare-submoduleWith-onlydefinesconfig.nix
> @@ -0,0 +1,20 @@
> +{ lib, ... }:
> +let
> +  sub = {
> +    options.config = lib.mkOption {

```suggestion
    # An option named `config`; reason to have `onlyDefinesConfig = true;`
    options.config = lib.mkOption {
```
