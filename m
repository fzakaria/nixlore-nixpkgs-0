From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiny-dfr: 0.3.5 -> commit a04f1ab
Date: Fri, 06 Feb 2026 21:05:07 +0000
Message-ID: <487402.rc2776012265@nixpkgs.nixlore.dev>
In-Reply-To: <487402.patch.fe2bb056fbaf@nixpkgs.nixlore.dev>
References: <487402@nixpkgs.nixlore.dev> <487402.patch.fe2bb056fbaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487402#discussion_r2776012265
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tiny-dfr/package.nix b/pkgs/by-name/ti/tiny-dfr/package.nix
> @@ -16,16 +16,16 @@
> [...]
> +  version = "0.3.6";
>  
>    src = fetchFromGitHub {
>      owner = "AsahiLinux";
>      repo = "tiny-dfr";
> -    tag = "v${version}";
> -    hash = "sha256-G4OeYZH3VF6fKWxHYLTmwzQmQ4JupgYNH/6aJSgINvg=";
> +    rev = "a04f1ab";

Please use the full commit id.
