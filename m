From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-backgroundremoval: 1.1.13 -> 1.3.7
Date: Thu, 26 Mar 2026 21:53:28 +0000
Message-ID: <502950.rc2997863665@nixpkgs.nixlore.dev>
In-Reply-To: <502950.patch.4ba5b1adf5d8@nixpkgs.nixlore.dev>
References: <502950@nixpkgs.nixlore.dev> <502950.patch.4ba5b1adf5d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502950#discussion_r2997863665
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/obs-backgroundremoval/default.nix b/pkgs/applications/video/obs-studio/plugins/obs-backgroundremoval/default.nix
> @@ -13,19 +14,21 @@
> [...]
>    pname = "obs-backgroundremoval";
> -  version = "1.1.13";
> +  version = "1.3.7";
>  
>    src = fetchFromGitHub {
>      owner = "occ-ai";
>      repo = "obs-backgroundremoval";
>      rev = version;

```suggestion
    tag = version;
```
