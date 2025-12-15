From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edname: 1.0.1 -> 1.0.2
Date: Mon, 15 Dec 2025 19:11:37 +0000
Message-ID: <470954.rc2620526566@nixpkgs.nixlore.dev>
In-Reply-To: <470954.patch.af7f1d5316dc@nixpkgs.nixlore.dev>
References: <470954@nixpkgs.nixlore.dev> <470954.patch.af7f1d5316dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470954#discussion_r2620526566
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edname/package.nix b/pkgs/by-name/ed/edname/package.nix
> @@ -1,23 +1,25 @@
> [...]
>  
>    src = fetchFromGitea {
>      domain = "git.tudbut.de";
>      owner = "TudbuT";
>      repo = "edname";
> -    rev = "v1.0.1";
> -    hash = "sha256-Bj7c18O+Z64KlpTNG3FvR17YM2GsTOUyFuapUyhgZ6M=";
> +    rev = "v${version}";

```suggestion
    rev = "v${finalAttrs.version}";
```
