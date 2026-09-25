From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-bug: 0.10.1 -> 0.11.0
Date: Fri, 25 Sep 2026 15:15:02 +0000
Message-ID: <565938.rc4105921708@nixpkgs.nixlore.dev>
In-Reply-To: <565938.patch.d347ac79db8d@nixpkgs.nixlore.dev>
References: <565938@nixpkgs.nixlore.dev> <565938.patch.d347ac79db8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565938#discussion_r4105921708
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-bug/package.nix b/pkgs/by-name/gi/git-bug/package.nix
> @@ -1,30 +1,103 @@
> [...]
> +  __structuredAttrs = true;
>  
>    src = fetchFromGitHub {
>      owner = "git-bug";
>      repo = "git-bug";
>      rev = "v${finalAttrs.version}";
> -    sha256 = "sha256-iLYhVv6QMZStuNtxvvIylFSVb1zLfC58NU2QJChFfug=";
> +    sha256 = "sha256-lyQy6P929SQcmXZ1GI+5MtXoYD0b0xr69X9/y+1xCUs=";

```suggestion
    hash = "sha256-lyQy6P929SQcmXZ1GI+5MtXoYD0b0xr69X9/y+1xCUs=";
```
