From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rocmPackages: 7.2.3 -> 7.2.4
Date: Mon, 12 Oct 2026 04:44:02 +0000
Message-ID: <572764.rc4244739529@nixpkgs.nixlore.dev>
In-Reply-To: <572764.patch.a1f37187acd9@nixpkgs.nixlore.dev>
References: <572764@nixpkgs.nixlore.dev> <572764.patch.a1f37187acd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572764#discussion_r4244739529
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/rocprofiler-sdk/default.nix b/pkgs/development/rocm-modules/rocprofiler-sdk/default.nix
> @@ -57,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
>      owner = "ROCm";
>      repo = "rocm-systems";
>      tag = "rocm-${finalAttrs.version}";
> -    hash = "sha256-SQjV1FnAgnK1LS5SiApgfvDSjB3AKpucja+PBZSmLvQ=";
> +    hash = "sha256-yI2n1OTym0f3uhuiHDYHs+dr0YGKW/hIlwtkS8ll/R8=";

getting a hash mismatch on this
