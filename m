From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xperifirm: init at 5.8.1
Date: Sun, 22 Mar 2026 09:21:29 +0000
Message-ID: <499538.rc2971296377@nixpkgs.nixlore.dev>
In-Reply-To: <499538.patch.5d4ba9cc6d49@nixpkgs.nixlore.dev>
References: <499538@nixpkgs.nixlore.dev> <499538.patch.5d4ba9cc6d49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499538#discussion_r2971296377
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xp/xperifirm/package.nix b/pkgs/by-name/xp/xperifirm/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +  pname = "xperifirm";
> +  version = "5.8.1";
> +
> +  src = fetchzip {
> +    url = "https://xdaforums.com/attachments/xperifirm-5-8-1-by-igor-eisberg-zip.6286497/";
> +    extension = "zip";
> +    stripRoot = false;
> +    sha256 = "sha256-G/wF2wwEbD6+zt20cIoGtFlYCyie2roDP7TO9FBfUuo=";

```suggestion
    hash = "sha256-G/wF2wwEbD6+zt20cIoGtFlYCyie2roDP7TO9FBfUuo=";
```
