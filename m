From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dummyhttp: 1.1.2 -> 1.1.3
Date: Tue, 05 May 2026 12:06:58 +0000
Message-ID: <513622.rc3188258362@nixpkgs.nixlore.dev>
In-Reply-To: <513622.patch.390f35469db1@nixpkgs.nixlore.dev>
References: <513622@nixpkgs.nixlore.dev> <513622.patch.390f35469db1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513622#discussion_r3188258362
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/dummyhttp/package.nix b/pkgs/by-name/du/dummyhttp/package.nix
> @@ -1,27 +1,32 @@
> [...]
>    pname = "dummyhttp";
> -  version = "1.1.2";
> +  version = "1.1.3";
>  
>    src = fetchFromGitHub {
>      owner = "svenstaro";
>      repo = "dummyhttp";
>      rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
