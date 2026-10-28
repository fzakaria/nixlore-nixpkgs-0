From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openvino-intel-npu-compiler: init at 2026.38-rc1
Date: Wed, 28 Oct 2026 17:53:09 +0000
Message-ID: <570230.rc4404162281@nixpkgs.nixlore.dev>
In-Reply-To: <570230.patch.88044375479a@nixpkgs.nixlore.dev>
References: <570230@nixpkgs.nixlore.dev> <570230.patch.88044375479a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570230#discussion_r4404162281
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openvino-intel-npu-compiler/package.nix b/pkgs/by-name/op/openvino-intel-npu-compiler/package.nix
> @@ -0,0 +1,135 @@
> [...]
> +    tag = "npu_ud_2026_38_rc1";
> +    fetchLFS = true;
> +    fetchSubmodules = true;
> +    hash = "sha256-rXUysfCLKc3VKavc3lG8BZtWLgvQVPTI/QP11Xk8F/Y=";
> +  };
> +
> +  # Pinned to the OpenVINO revision in validation/openvino_config.json, which
> +  # upstream validates against, so it is fetched separately from openvino's source.

We cannot use our realistically here?
