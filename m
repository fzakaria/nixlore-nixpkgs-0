From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spdk: 24.09 -> 25.05
Date: Thu, 21 Aug 2025 10:27:07 +0000
Message-ID: <435519.rc2290609961@nixpkgs.nixlore.dev>
In-Reply-To: <435519.patch.f3ca592e94d4@nixpkgs.nixlore.dev>
References: <435519@nixpkgs.nixlore.dev> <435519.patch.f3ca592e94d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435519#discussion_r2290609961
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spdk/package.nix b/pkgs/by-name/sp/spdk/package.nix
> @@ -25,20 +25,20 @@
> [...]
> +    hash = "sha256-Js78FLkLN4GpJlgO+h4jIiEdThciBugbLTB6elFi2TI=";
>      fetchSubmodules = true;
>    };
>  
>    nativeBuildInputs = [
>      python3
>      python3.pkgs.pip
> -    python3.pkgs.setuptools

TODO: re-enable shared linking.
