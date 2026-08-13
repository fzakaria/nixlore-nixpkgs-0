From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prime-server: 0.7.0 -> 0.13.1
Date: Thu, 13 Aug 2026 11:46:27 +0000
Message-ID: <547724.rc3775035077@nixpkgs.nixlore.dev>
In-Reply-To: <547724.patch.b5ebc835dfbd@nixpkgs.nixlore.dev>
References: <547724@nixpkgs.nixlore.dev> <547724.patch.b5ebc835dfbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547724#discussion_r3775035077
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prime-server/package.nix b/pkgs/by-name/pr/prime-server/package.nix
> @@ -8,33 +8,51 @@
> [...]
>    };
>  
>    nativeBuildInputs = [
>      cmake
>      pkg-config
>    ];
> -  buildInputs = [
> +  propagatedBuildInputs = [

Do we really need to do this?
