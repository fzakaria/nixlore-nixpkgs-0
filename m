From: "ryan4yin" <ryan4yin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openvino-intel-npu-compiler: init at 2026.38-rc1
Date: Fri, 30 Oct 2026 11:48:02 +0000
Message-ID: <570230.rc4423269203@nixpkgs.nixlore.dev>
In-Reply-To: <570230.rc4404158130@nixpkgs.nixlore.dev>
References: <570230@nixpkgs.nixlore.dev> <570230.rc4404158130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570230#discussion_r4423269203
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openvino-intel-npu-compiler/package.nix b/pkgs/by-name/op/openvino-intel-npu-compiler/package.nix
> @@ -0,0 +1,135 @@
> [...]
> +  level-zero,
> +  onetbb,
> +  pugixml,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "openvino-intel-npu-compiler";
> +  version = "2026.38rc1";

Upstream only publishes rc tags (`npu_ud_<year>_<week>_rcN`), there are no final releases. `npu_ud_2026_38_rc1` is the latest.
https://github.com/openvinotoolkit/npu_compiler/releases
