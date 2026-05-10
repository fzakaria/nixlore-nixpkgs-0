From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] function-runner: 9.0.0 -> 9.1.2
Date: Sun, 10 May 2026 15:03:47 +0000
Message-ID: <517386.rc3215039785@nixpkgs.nixlore.dev>
In-Reply-To: <517386.patch.5a6945caae15@nixpkgs.nixlore.dev>
References: <517386@nixpkgs.nixlore.dev> <517386.patch.5a6945caae15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517386#discussion_r3215039785
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fu/function-runner/package.nix b/pkgs/by-name/fu/function-runner/package.nix
> @@ -2,20 +2,42 @@
> [...]
> -    sha256 = "sha256-xzajHtFs7cp7D1ZdG3jBFbjheTSgWR/Vz4fkew3iAkc=";
> +    sha256 = "sha256-KvReKvmF3i4zlfM8uj3KHamjfudcrhqrKGfK8O5tMpE=";
>    };
>  
> -  cargoHash = "sha256-fRLBKHsb+y2uyqWejRBmJm+t5CAkL9ScQl6iVCksahU=";
> +  cargoHash = "sha256-gnEps/o+C8UpukO1oRF4qlhNsoAmyUmxMKGAgSykNY0=";
> +
> +  nativeBuildInputs = [ openssl ];

```suggestion
  nativeBuildInputs = [ pkg-config ];
  
  buildInputs = [ openssl ];
```

Please use `pkg-config` instead of setting the directories manually.
