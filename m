From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] symphony: 5.7.2 -> 5.7.3
Date: Fri, 26 Sep 2025 20:37:20 +0000
Message-ID: <446066.rc2383450523@nixpkgs.nixlore.dev>
In-Reply-To: <446066.patch.b0b62fc1564d@nixpkgs.nixlore.dev>
References: <446066@nixpkgs.nixlore.dev> <446066.patch.b0b62fc1564d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446066#discussion_r2383450523
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/symphony/package.nix b/pkgs/by-name/sy/symphony/package.nix
> @@ -13,15 +13,15 @@
> [...]
> +  version = "5.7.3";
>  
>    outputs = [ "out" ];
>  
>    src = fetchFromGitHub {
>      owner = "coin-or";
>      repo = "SYMPHONY";
>      rev = "releases/${version}";

```suggestion
    tag = "releases/${version}";
```
