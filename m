From: "jemand771" <jemand771@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] comaps: 2025.11.07-2 -> 2026.03.23-5
Date: Mon, 30 Mar 2026 16:00:54 +0000
Message-ID: <504172.rc3010740119@nixpkgs.nixlore.dev>
In-Reply-To: <504172.patch.02ab4a0319cc@nixpkgs.nixlore.dev>
References: <504172@nixpkgs.nixlore.dev> <504172.patch.02ab4a0319cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504172#discussion_r3010740119
X-GitHub-Login: jemand771
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/comaps/package.nix b/pkgs/by-name/co/comaps/package.nix
> @@ -36,18 +37,17 @@ let
> [...]
>      tag = "v${version}";
> -    hash = "sha256-m1YOA24Avoia6YMXKcsuCdPwzxdn7Qc3kZLXGsWjTbs=";
> +    hash = "sha256-1bD0QiEZu6nB7wwBpfpEf+WypqbOd9XuXbq7FDTL7bw=";
>      fetchSubmodules = true;
>    };
>  
>    patches = [
> -    ./remove-lto.patch

This sounds a bit odd, but since you were the original PR author I assume this is correct and just no longer needed
