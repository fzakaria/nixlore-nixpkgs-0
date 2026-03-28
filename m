From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {klayout, python3Packages.klayout, python3Packages.kfactory, python3Packages.gdsfactory}: update
Date: Sat, 28 Mar 2026 12:44:42 +0000
Message-ID: <504362.rc3004793653@nixpkgs.nixlore.dev>
In-Reply-To: <504362.patch.5bd069a82080@nixpkgs.nixlore.dev>
References: <504362@nixpkgs.nixlore.dev> <504362.patch.5bd069a82080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504362#discussion_r3004793653
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/klayout/default.nix b/pkgs/applications/misc/klayout/default.nix
> @@ -17,13 +17,13 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "KLayout";
>      repo = "klayout";
>      rev = "v${version}";
> -    hash = "sha256-WigRictn6CxOPId2YitlEm43vEw+dSRWdoareD9HtMc=";
> +    hash = "sha256-W8ry1+wxVOUxg4hXMd0OpcaWcVr6wUBC3eGgDney2Xc=";
>    };

```suggestion
  };
  
  strictDeps = true;
```
