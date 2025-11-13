From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-hookshot: cleanup
Date: Thu, 13 Nov 2025 12:46:12 +0000
Message-ID: <460519.rc2523337879@nixpkgs.nixlore.dev>
In-Reply-To: <460519.patch.d61bed73d744@nixpkgs.nixlore.dev>
References: <460519@nixpkgs.nixlore.dev> <460519.patch.d61bed73d744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460519#discussion_r2523337879
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matrix-hookshot/package.nix b/pkgs/by-name/ma/matrix-hookshot/package.nix
> @@ -5,87 +5,86 @@
> [...]
> +  version = "7.1.0";
>  
>    src = fetchFromGitHub {
>      owner = "matrix-org";
>      repo = "matrix-hookshot";
> -    rev = data.version;
> -    hash = data.srcHash;
> +    tag = "7.1.0";

```suggestion
    tag = finalAttrs.version;
```
