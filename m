From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fscan: 2.0.1 -> 2.0.2
Date: Mon, 27 Apr 2026 19:19:00 +0000
Message-ID: <513247.rc3149643648@nixpkgs.nixlore.dev>
In-Reply-To: <513247.patch.3776b914b8d4@nixpkgs.nixlore.dev>
References: <513247@nixpkgs.nixlore.dev> <513247.patch.3776b914b8d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513247#discussion_r3149643648
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fs/fscan/package.nix b/pkgs/by-name/fs/fscan/package.nix
> @@ -6,16 +6,16 @@
> [...]
> +  version = "2.0.2";
>  
>    src = fetchFromGitHub {
>      owner = "shadow1ng";
>      repo = "fscan";
> -    rev = finalAttrs.version;
> -    hash = "sha256-OFlwL7PXKOPKIW2YCirCGCXRCGIWYMmYHMmSU2he/tw=";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
