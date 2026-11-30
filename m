From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rbw: change source to use new supported fork
Date: Mon, 30 Nov 2026 21:17:38 +0000
Message-ID: <594969.rc4745623458@nixpkgs.nixlore.dev>
In-Reply-To: <594969.patch.39f72dc93dc5@nixpkgs.nixlore.dev>
References: <594969@nixpkgs.nixlore.dev> <594969.patch.39f72dc93dc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594969#discussion_r4745623458
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rb/rbw/package.nix b/pkgs/by-name/rb/rbw/package.nix
> @@ -21,14 +21,14 @@
> [...]
>    pname = "rbw";
> -  version = "1.15.0";
> +  version = "1.19.0";
>  
>    src = fetchzip {
> -    url = "https://git.tozt.net/rbw/snapshot/rbw-${finalAttrs.version}.tar.gz";
> -    hash = "sha256-N/s1flB+s2HwEeLsf7YlJG+5TJgP8Wu7PHNPWmVfpIo=";
> +    url = "https://github.com/TimotheFCN/rbw-ng/archive/refs/tags/${finalAttrs.version}.tar.gz";

Please use `fetchFromGitHub` instead.
