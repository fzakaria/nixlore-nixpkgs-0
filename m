From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openvino-intel-npu-compiler: init at 2026.38-rc1
Date: Mon, 05 Oct 2026 19:28:59 +0000
Message-ID: <570230.rc4187912664@nixpkgs.nixlore.dev>
In-Reply-To: <570230.patch.88044375479a@nixpkgs.nixlore.dev>
References: <570230@nixpkgs.nixlore.dev> <570230.patch.88044375479a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570230#discussion_r4187912664
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openvino-intel-npu-compiler/package.nix b/pkgs/by-name/op/openvino-intel-npu-compiler/package.nix
> @@ -0,0 +1,148 @@
> [...]
> +  };
> +
> +  # The OpenVINO revision this compiler tag was cut against
> +  # (validation/openvino_config.json). The openvino package's source cannot be
> +  # reused: this compiler needs targets (openvino::level-zero-ext,
> +  # openvino::npu_zero_utils) that newer OpenVINO releases dropped. Update this
> +  # source pin with the compiler; the standalone openvino package is versioned
> +  # independently.

```suggestion
  # The OpenVINO revision was taken from validation/openvino_config.json.
  # The openvino package's source cannot be reused: this compiler needs targets (openvino::level-zero-ext, openvino::npu_zero_utils) that newer OpenVINO releases dropped.
```
