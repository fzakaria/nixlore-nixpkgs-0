From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxqt-panel-profiles: 1.2 -> 1.3
Date: Wed, 20 Aug 2025 09:31:02 +0000
Message-ID: <434288.rc2287569805@nixpkgs.nixlore.dev>
In-Reply-To: <434288.patch.a9557405ce24@nixpkgs.nixlore.dev>
References: <434288@nixpkgs.nixlore.dev> <434288.patch.a9557405ce24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434288#discussion_r2287569805
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lx/lxqt-panel-profiles/package.nix b/pkgs/by-name/lx/lxqt-panel-profiles/package.nix
> @@ -13,14 +13,14 @@ let
> [...]
> -  version = "1.2";
> +  version = "v1.3";
>  
>    src = fetchFromGitea {
>      domain = "codeberg.org";
>      owner = "MrReplikant";
>      repo = "lxqt-panel-profiles";
>      rev = version;

```suggestion
    rev = "v${version}";
```
