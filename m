From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openvino-intel-npu-compiler: init at 2026.38-rc1
Date: Mon, 05 Oct 2026 19:29:13 +0000
Message-ID: <570230.rc4187914553@nixpkgs.nixlore.dev>
In-Reply-To: <570230.patch.88044375479a@nixpkgs.nixlore.dev>
References: <570230@nixpkgs.nixlore.dev> <570230.patch.88044375479a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570230#discussion_r4187914553
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openvino-intel-npu-compiler/package.nix b/pkgs/by-name/op/openvino-intel-npu-compiler/package.nix
> @@ -0,0 +1,148 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +    ninja
> +    pkg-config
> +    python3
> +    git

```suggestion
    gitMinimal
```
