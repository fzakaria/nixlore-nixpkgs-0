From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.Ordinal: 0.5.4 -> 0.5.6
Date: Fri, 24 Apr 2026 04:55:42 +0000
Message-ID: <496086.rc3135532265@nixpkgs.nixlore.dev>
In-Reply-To: <496086.patch.719809a40484@nixpkgs.nixlore.dev>
References: <496086@nixpkgs.nixlore.dev> <496086.patch.719809a40484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496086#discussion_r3135532265
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/Ordinal/default.nix b/pkgs/development/coq-modules/Ordinal/default.nix
> @@ -12,18 +13,21 @@ mkCoqDerivation {
>      with lib.versions;
>      lib.switch coq.version [
>        {
> -        case = range "8.12" "8.20";
> -        out = "0.5.4";
> +        case = range "8.12" "9.1";

```suggestion
        case = range "8.12" "9.2";
```
