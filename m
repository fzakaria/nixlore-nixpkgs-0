From: "HHR2020" <HHR2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {linyaps-box, linyaps}: init
Date: Fri, 19 Sep 2025 13:04:42 +0000
Message-ID: <442883.rc2362822761@nixpkgs.nixlore.dev>
In-Reply-To: <442883.patch.8be638759f35@nixpkgs.nixlore.dev>
References: <442883@nixpkgs.nixlore.dev> <442883.patch.8be638759f35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442883#discussion_r2362822761
X-GitHub-Login: HHR2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linyaps-box/package.nix b/pkgs/by-name/li/linyaps-box/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    gtest
> +    libcap
> +    libseccomp
> +    nlohmann_json
> +  ];
> +
> +  cmakeFlags = [
> +    "-Dlinyaps-box_ENABLE_SECCOMP=ON"

```suggestion
    (lib.cmakeBool "linyaps-box_ENABLE_SECCOMP" true)
```
