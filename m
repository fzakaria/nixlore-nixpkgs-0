From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ollama: add vulkan acceleration option
Date: Thu, 20 Nov 2025 23:10:44 +0000
Message-ID: <463430.rc2548001992@nixpkgs.nixlore.dev>
In-Reply-To: <463430.patch.7014a7115579@nixpkgs.nixlore.dev>
References: <463430@nixpkgs.nixlore.dev> <463430.patch.7014a7115579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463430#discussion_r2548001992
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ollama.nix b/nixos/modules/services/misc/ollama.nix
> @@ -119,6 +120,7 @@ in
>              - may require overriding gpu type with `services.ollama.rocmOverrideGfx`
>                if rocm doesn't detect your AMD gpu
>            - `"cuda"`: supported by most modern NVIDIA GPUs
> +          - `"vulkan"`: supported most modern GPUs on Linux

nitpick: I feel that this should say `supported by most` or `supports most`, not `supported most`
