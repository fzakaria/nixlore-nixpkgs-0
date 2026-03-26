From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] obs-studio-plugins: update 6 plugins to latest
Date: Thu, 26 Mar 2026 21:50:42 +0000
Message-ID: <503182.rc2997853898@nixpkgs.nixlore.dev>
In-Reply-To: <503182.patch.287648eeb568@nixpkgs.nixlore.dev>
References: <503182@nixpkgs.nixlore.dev> <503182.patch.287648eeb568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503182#discussion_r2997853898
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/obs-livesplit-one/default.nix b/pkgs/applications/video/obs-studio/plugins/obs-livesplit-one/default.nix
> @@ -10,16 +10,16 @@
> [...]
>    pname = "obs-livesplit-one";
> -  version = "0.4.1";
> +  version = "0.4.2";
>  
>    src = fetchFromGitHub {
>      owner = "LiveSplit";
>      repo = "obs-livesplit-one";
>      rev = "v${version}";

```suggestion
    tag = "v${version}";
```
