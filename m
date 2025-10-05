From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/limesurvey: nginx support
Date: Sun, 05 Oct 2025 14:47:59 +0000
Message-ID: <448680.rc2404518726@nixpkgs.nixlore.dev>
In-Reply-To: <448680.patch.fad51e608f49@nixpkgs.nixlore.dev>
References: <448680@nixpkgs.nixlore.dev> <448680.patch.fad51e608f49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448680#discussion_r2404518726
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/limesurvey/package.nix b/pkgs/by-name/li/limesurvey/package.nix
> @@ -4,17 +4,18 @@
> [...]
>    pname = "limesurvey";
> -  version = "6.10.2+250127";
> +  version = "6.15.14+250924";
>  
>    src = fetchFromGitHub {
>      owner = "LimeSurvey";
>      repo = "LimeSurvey";
>      rev = version;

```suggestion
    tag = version;
```
