From: "pseudocc" <pseudocc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openvino-intel-npu-compiler: init at 2026.38-rc1
Date: Mon, 05 Oct 2026 09:51:59 +0000
Message-ID: <570230.rc4182704003@nixpkgs.nixlore.dev>
In-Reply-To: <570230.patch.0839ff003823@nixpkgs.nixlore.dev>
References: <570230@nixpkgs.nixlore.dev> <570230.patch.0839ff003823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570230#discussion_r4182704003
X-GitHub-Login: pseudocc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-npu-driver/package.nix b/pkgs/by-name/in/intel-npu-driver/package.nix
> @@ -7,6 +7,7 @@
>    cmake,
>    git,
>    level-zero,
> +  openvino-intel-npu-compiler,

From my understanding of the NPU stack, put this npu-compiler here is the right way.
