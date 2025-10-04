From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cffi: 1.17.1 -> 2.0.0
Date: Sat, 04 Oct 2025 14:46:36 +0000
Message-ID: <445749.rc2404013794@nixpkgs.nixlore.dev>
In-Reply-To: <445749.rc2404008014@nixpkgs.nixlore.dev>
References: <445749@nixpkgs.nixlore.dev> <445749.rc2404008014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445749#discussion_r2404013794
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cffi/default.nix b/pkgs/development/python-modules/cffi/default.nix
> @@ -1,75 +1,49 @@
> [...]
> +  version = "2.0.0";
> +  pyproject = true;
>  
> -    nativeBuildInputs = [ pkg-config ];
> +  src = fetchFromGitHub {
> +    owner = "python-cffi";
> +    repo = "cffi";
> +    tag = "v2.0.0";

missed that
