From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ollama: add vulkan acceleration option
Date: Fri, 21 Nov 2025 09:49:01 +0000
Message-ID: <463430.rc2549155825@nixpkgs.nixlore.dev>
In-Reply-To: <463430.rc2548001992@nixpkgs.nixlore.dev>
References: <463430@nixpkgs.nixlore.dev> <463430.rc2548001992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463430#discussion_r2549155825
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ollama.nix b/nixos/modules/services/misc/ollama.nix
> @@ -119,6 +120,7 @@ in
>              - may require overriding gpu type with `services.ollama.rocmOverrideGfx`
>                if rocm doesn't detect your AMD gpu
>            - `"cuda"`: supported by most modern NVIDIA GPUs
> +          - `"vulkan"`: supported most modern GPUs on Linux

that's a typo, I'll add the "by"
