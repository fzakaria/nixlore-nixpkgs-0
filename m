From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama-vulkan: init package
Date: Tue, 28 Oct 2025 14:55:14 +0000
Message-ID: <456459.rc2469899175@nixpkgs.nixlore.dev>
In-Reply-To: <456459.patch.115a7b7e0efe@nixpkgs.nixlore.dev>
References: <456459@nixpkgs.nixlore.dev> <456459.patch.115a7b7e0efe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456459#discussion_r2469899175
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
> @@ -50,9 +56,11 @@ let
>  
>    rocmRequested = shouldEnable "rocm" config.rocmSupport;
>    cudaRequested = shouldEnable "cuda" config.cudaSupport;
> +  vulkanRequested = shouldEnable "vulkan" config.cudaSupport;

maybe this should be vulkanSupport?

```suggestion
  vulkanRequested = shouldEnable "vulkan" config.vulkanSupport;
```
