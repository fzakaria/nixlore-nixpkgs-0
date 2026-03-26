From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] obs-studio-plugins: update 6 plugins to latest
Date: Thu, 26 Mar 2026 21:50:00 +0000
Message-ID: <503182.rc2997851195@nixpkgs.nixlore.dev>
In-Reply-To: <503182.patch.f0e397a05341@nixpkgs.nixlore.dev>
References: <503182@nixpkgs.nixlore.dev> <503182.patch.f0e397a05341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503182#discussion_r2997851195
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/obs-stroke-glow-shadow.nix b/pkgs/applications/video/obs-studio/plugins/obs-stroke-glow-shadow.nix
> @@ -8,13 +8,13 @@
> [...]
>    pname = "obs-stroke-glow-shadow";
> -  version = "v1.5.2";
> +  version = "v1.5.3";
>  
>    src = fetchFromGitHub {
>      owner = "FiniteSingularity";
>      repo = "obs-stroke-glow-shadow";
>      rev = version;

```suggestion
    tag = "v${version}";
```
