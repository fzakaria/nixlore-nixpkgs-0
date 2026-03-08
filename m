From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sylk: 3.7.0 -> 3.8.0; build from source
Date: Sun, 08 Mar 2026 09:36:59 +0000
Message-ID: <487574.rc2901603921@nixpkgs.nixlore.dev>
In-Reply-To: <487574.rc2901550982@nixpkgs.nixlore.dev>
References: <487574@nixpkgs.nixlore.dev> <487574.rc2901550982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487574#discussion_r2901603921
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/sylk/package.nix b/pkgs/by-name/sy/sylk/package.nix
> @@ -1,48 +1,137 @@
> [...]
>  
> -  src = fetchurl {
> -    url = "https://download.ag-projects.com/Sylk/Sylk-${version}-x86_64.AppImage";
> -    hash = "sha256-3lWWc3aSn+aKM/gX4v2suVbj5sZPKl1r36eQP3a2pNg=";
> +  src = fetchFromGitHub {
> +    owner = "AGProjects";
> +    repo = "sylk-webrtc";
> +    rev = finalAttrs.version;

Nice catch.
