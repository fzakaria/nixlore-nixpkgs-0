From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperless-ngx: 2.20.4 -> 2.20.5
Date: Wed, 21 Jan 2026 23:27:35 +0000
Message-ID: <482007.rc2714703510@nixpkgs.nixlore.dev>
In-Reply-To: <482007.patch.65e7fe7be2ef@nixpkgs.nixlore.dev>
References: <482007@nixpkgs.nixlore.dev> <482007.patch.65e7fe7be2ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482007#discussion_r2714703510
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
> @@ -30,13 +30,13 @@
> [...]
> +  version = "2.20.5";
>  
>    src = fetchFromGitHub {
>      owner = "paperless-ngx";
>      repo = "paperless-ngx";
>      tag = "v${version}";
> -    hash = "sha256-xWyYisSJ5FKU+ZFrCtjo94TjqXCzHDVdPAISMTX0Tt8=";
> +    hash = "sha256-KuUg3dqRnsHzKHU6SmLzsIHja6fTFj+ws233MQ3v9Xg=";

```suggestion
    hash = "sha256-EZaAn55gilvTitAo0p7U3BeqNI9iYIWg147BbO2fp9M=";
```
