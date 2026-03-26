From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] obs-studio-plugins: update 6 plugins to latest
Date: Thu, 26 Mar 2026 21:50:25 +0000
Message-ID: <503182.rc2997852879@nixpkgs.nixlore.dev>
In-Reply-To: <503182.patch.c1e167286201@nixpkgs.nixlore.dev>
References: <503182@nixpkgs.nixlore.dev> <503182.patch.c1e167286201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503182#discussion_r2997852879
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/obs-multi-rtmp/default.nix b/pkgs/applications/video/obs-studio/plugins/obs-multi-rtmp/default.nix
> @@ -5,29 +5,19 @@
> [...]
>    pname = "obs-multi-rtmp";
> -  version = "0.6.0.1";
> +  version = "0.7.3.2";
>  
>    src = fetchFromGitHub {
>      owner = "sorayuki";
>      repo = "obs-multi-rtmp";
>      rev = version;

```suggestion
    rev = version;
```
