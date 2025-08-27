From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/crowdsec: init module
Date: Wed, 27 Aug 2025 15:03:12 +0000
Message-ID: <437310.rc2304253654@nixpkgs.nixlore.dev>
In-Reply-To: <437310.patch.de66c73a1938@nixpkgs.nixlore.dev>
References: <437310@nixpkgs.nixlore.dev> <437310.patch.de66c73a1938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437310#discussion_r2304253654
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -30,14 +30,14 @@
> [...]
>  
>     `handle == github` is strongly preferred whenever `github` is an acceptable attribute name and is short and convenient.
>  
>     If `github` begins with a numeral, `handle` should be prefixed with an underscore.
>     ```nix
>     _1example = {
> -     github = "1example";
> +   github = "1example";

Same:
```suggestion
     github = "1example";
```
