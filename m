From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] treewide: almost-drop KF5
Date: Tue, 05 May 2026 13:50:47 +0000
Message-ID: <513691.rc3188947736@nixpkgs.nixlore.dev>
In-Reply-To: <513691.patch.7deaf1716c61@nixpkgs.nixlore.dev>
References: <513691@nixpkgs.nixlore.dev> <513691.patch.7deaf1716c61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513691#discussion_r3188947736
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/minitube/default.nix b/pkgs/applications/video/minitube/default.nix
> @@ -18,21 +15,21 @@
> [...]
> +  version = "4.0";
>  
>    src = fetchFromGitHub {
> -    hash = "sha256-ROqROQsV8ddrxYT5mMdkf6rCgCoGr1jpxQ1ohcoEaQs=";
> -    rev = version;
>      repo = "minitube";
>      owner = "flaviotordini";
> +    rev = version;

```suggestion
    tag = version;
```
