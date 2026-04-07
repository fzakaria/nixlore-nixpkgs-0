From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qradiolink: 0.9.1-3 -> 0.10.2-1
Date: Tue, 07 Apr 2026 09:28:10 +0000
Message-ID: <507479.rc3044075807@nixpkgs.nixlore.dev>
In-Reply-To: <507479.patch.02f91c884a73@nixpkgs.nixlore.dev>
References: <507479@nixpkgs.nixlore.dev> <507479.patch.02f91c884a73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507479#discussion_r3044075807
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qr/qradiolink/package.nix b/pkgs/by-name/qr/qradiolink/package.nix
> @@ -28,28 +27,15 @@
> [...]
>  
> -  src = fetchFromGitHub {
> +  src = fetchFromCodeberg {
>      owner = "qradiolink";
>      repo = "qradiolink";
> -    tag = version;
> -    hash = "sha256-0inXfeOSVmJYtNhD6WBExjT43STfBjePomKILxoHO6Q=";
> +    rev = version;

```suggestion
    tag = version;
```
