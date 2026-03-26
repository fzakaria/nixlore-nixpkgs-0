From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] obs-studio-plugins: update 6 plugins to latest
Date: Thu, 26 Mar 2026 21:50:34 +0000
Message-ID: <503182.rc2997853431@nixpkgs.nixlore.dev>
In-Reply-To: <503182.patch.119e13b425b1@nixpkgs.nixlore.dev>
References: <503182@nixpkgs.nixlore.dev> <503182.patch.119e13b425b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503182#discussion_r2997853431
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/obs-move-transition.nix b/pkgs/applications/video/obs-studio/plugins/obs-move-transition.nix
> @@ -8,13 +8,13 @@
> [...]
>    pname = "obs-move-transition";
> -  version = "3.1.5";
> +  version = "3.2.1";
>  
>    src = fetchFromGitHub {
>      owner = "exeldro";
>      repo = "obs-move-transition";
>      rev = version;

```suggestion
    tag = version;
```
