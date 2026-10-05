From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openvino-intel-npu-compiler: init at 2026.38-rc1
Date: Mon, 05 Oct 2026 19:27:45 +0000
Message-ID: <570230.rc4187903322@nixpkgs.nixlore.dev>
In-Reply-To: <570230.patch.88044375479a@nixpkgs.nixlore.dev>
References: <570230@nixpkgs.nixlore.dev> <570230.patch.88044375479a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570230#discussion_r4187903322
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openvino-intel-npu-compiler/package.nix b/pkgs/by-name/op/openvino-intel-npu-compiler/package.nix
> @@ -0,0 +1,148 @@
> [...]
> +  # OpenVINO Intel NPU Compiler (VPUXCompilerL0), built as CiD (compiler in
> +  # driver) inside a matching OpenVINO tree. The runtime kernels embedded in the
> +  # compiler are stored with git-lfs, so fetchLFS retrieves their contents.
> +  # fetchSubmodules also pulls the pinned LLVM/MLIR
> +  # snapshot, npu_elf, the cost model and gtest-parallel.
> +  src = fetchgit {
> +    url = "https://github.com/openvinotoolkit/npu_compiler";
> +    rev = "0b38f7d42113ff329ac2bdd33583d123de4ccf2f"; # npu_ud_2026_38_rc1

```sugestion
    tag = "npu_ud_2026_38_rc1";
```
