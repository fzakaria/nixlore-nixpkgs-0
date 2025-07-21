From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdcc-cli: Init with 0.1.0
Date: Mon, 21 Jul 2025 04:24:11 +0000
Message-ID: <427039.rc2218157381@nixpkgs.nixlore.dev>
In-Reply-To: <427039.r3036465110@nixpkgs.nixlore.dev>
References: <427039@nixpkgs.nixlore.dev> <427039.r3036465110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427039#discussion_r2218157381
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xd/xdcc-cli/package.nix b/pkgs/by-name/xd/xdcc-cli/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  pname = "xdcc-cli";
> +  version = "0.1.0";
> +
> +  src = pkgs.fetchFromGitHub {
> +    owner = "jreiml";
> +    repo = "xdcc-cli";
> +    rev = "v${finalAttrs.version}";
> +    sha256 = "sha256-rPMerxQLB+/S3FtM4e5lCk0yAOUtWRhA8debwxbqmNI=";

```suggestion
    tag = "v${finalAttrs.version}";
    hash = "sha256-rPMerxQLB+/S3FtM4e5lCk0yAOUtWRhA8debwxbqmNI=";
```
