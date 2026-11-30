From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roc: nightly-2026-11-09-9e85de7 -> 0.1.0
Date: Mon, 30 Nov 2026 16:38:33 +0000
Message-ID: <594190.rc4742311157@nixpkgs.nixlore.dev>
In-Reply-To: <594190.patch.299cd99cc60a@nixpkgs.nixlore.dev>
References: <594190@nixpkgs.nixlore.dev> <594190.patch.299cd99cc60a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594190#discussion_r4742311157
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/roc/package.nix b/pkgs/by-name/ro/roc/package.nix
> @@ -10,18 +10,15 @@
> [...]
> +  version = "0.1.0";
>  
>    src = fetchFromGitHub {
>      owner = "roc-lang";
>      repo = "roc";
> -    rev = "9e85de7aba79eaeb8ca589ab6a1ea581274c8930";
> -    hash = "sha256-XK2CMrOkZ/03NC1X102RttEjFrtLT/1m9fZzy2eHuw8=";
> +    rev = "ee835686f9eae076bee7422c26e7cf8deb20aa0e";

```suggestion
    tag = finalAttrs.version;
```
