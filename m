From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-commander-rs: 0.11.0 -> 1.0.1
Date: Fri, 20 Nov 2026 21:47:12 +0000
Message-ID: <591008.rc4648091010@nixpkgs.nixlore.dev>
In-Reply-To: <591008.patch.0856e3c139e7@nixpkgs.nixlore.dev>
References: <591008@nixpkgs.nixlore.dev> <591008.patch.0856e3c139e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591008#discussion_r4648091010
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matrix-commander-rs/package.nix b/pkgs/by-name/ma/matrix-commander-rs/package.nix
> @@ -11,16 +11,16 @@
> [...]
> +  version = "1.0.1";
>  
>    src = fetchFromGitHub {
>      owner = "8go";
>      repo = "matrix-commander-rs";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-eWD1nj+xRWNkyC3lM/hIZACI2i1Awl9NTgslR8rJZSc=";
> +    hash = "sha256-SyAKKSPGO8yjP3Pgsr2sPW5cpNyNLiYTy7CDDAXdztw=";

```suggestion
    hash = "sha256-bdfdnMhV1O13iDL8WwL4pX8y6DTfHdBULaXdvcYObYk=";
```
