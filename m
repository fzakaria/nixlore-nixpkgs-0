From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nzbhydra2: build JAR from source
Date: Fri, 05 Dec 2025 17:42:20 +0000
Message-ID: <467584.rc2593457863@nixpkgs.nixlore.dev>
In-Reply-To: <467584.rc2592091234@nixpkgs.nixlore.dev>
References: <467584@nixpkgs.nixlore.dev> <467584.rc2592091234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467584#discussion_r2593457863
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nz/nzbhydra2/package.nix b/pkgs/by-name/nz/nzbhydra2/package.nix
> @@ -1,39 +1,85 @@
> [...]
> +      "generic-release"
> +      "linux-amd64-release"
> +      "linux-arm64-release"
> +      "windows-release"
> +    ]
> +  }";
> +in
> +maven.buildMavenPackage rec {

I tried, but apparently this is unsupported by `buildMavenPackage` (unless I'm missing something).
