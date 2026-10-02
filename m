From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release-cuda: add cudaCapabilities argument
Date: Fri, 02 Oct 2026 19:13:52 +0000
Message-ID: <515928.rc4168985695@nixpkgs.nixlore.dev>
In-Reply-To: <515928.patch.4502f1634160@nixpkgs.nixlore.dev>
References: <515928@nixpkgs.nixlore.dev> <515928.patch.4502f1634160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515928#discussion_r4168985695
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-cuda.nix b/pkgs/top-level/release-cuda.nix
> @@ -21,6 +21,10 @@ in
>      "aarch64-linux"
>    ],
>    variant ? "cuda",
> +  # Gate additonal functinality used by NVIDIA Jetson

```suggestion
  # Gate additional functionality used by NVIDIA Jetson
```
typos
