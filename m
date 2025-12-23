From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] jetbrains: idea-oss, pycharm-oss: 2025.1.1.1 -> 2025.3.1
Date: Tue, 23 Dec 2025 00:59:35 +0000
Message-ID: <470774.rc2641629021@nixpkgs.nixlore.dev>
In-Reply-To: <470774.patch.cea11ca72938@nixpkgs.nixlore.dev>
References: <470774@nixpkgs.nixlore.dev> <470774.patch.cea11ca72938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470774#discussion_r2641629021
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/source/build.nix b/pkgs/applications/editors/jetbrains/source/build.nix
> @@ -261,6 +245,9 @@ stdenvNoCC.mkDerivation rec {
>      ../patches/bump-jackson-core-in-source.patch
>    ];
>  
> +  # Regarding brokenPlugins.json:
> +  #  We provide an empty brokenPlugins.json because the original file is 2.8 MB in size and can't be reliably
> +  #  downloaded from archive.org without hash changes. The file is not important for the IDEs to function properly.

Not sure this needs to explicitly mention archive.org?


```suggestion
  #  downloaded without hash changes. The file is not important for the IDEs to function properly.
```
