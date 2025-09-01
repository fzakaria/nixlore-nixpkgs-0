From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] television: add wrapper helper
Date: Mon, 01 Sep 2025 03:35:36 +0000
Message-ID: <438728.rc2312820202@nixpkgs.nixlore.dev>
In-Reply-To: <438728.rc2312668528@nixpkgs.nixlore.dev>
References: <438728@nixpkgs.nixlore.dev> <438728.rc2312668528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438728#discussion_r2312820202
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/television/package.nix b/pkgs/by-name/te/television/package.nix
> @@ -19,25 +24,40 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      hash = "sha256-Ur6UTd3XsI2ZyVboQA9r3WDkl7hd1wQ0NCgTlYFF/C0=";
>    };
>  
> +  strictDeps = true;
> +  nativeBuildInputs = [

I don't think that is enough of a norm to really be actionable
