From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtsam: init at 4.3.0
Date: Sat, 21 Nov 2026 13:45:58 +0000
Message-ID: <550188.rc4652822664@nixpkgs.nixlore.dev>
In-Reply-To: <550188.rc4554055570@nixpkgs.nixlore.dev>
References: <550188@nixpkgs.nixlore.dev> <550188.rc4554055570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550188#discussion_r4652822664
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gt/gtsam/package.nix b/pkgs/by-name/gt/gtsam/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +  meta = {
> +    description = "Library for smoothing and mapping using factor graphs and Bayes networks";
> +    longDescription = ''
> +      GTSAM is a C++ library that implements smoothing and mapping (SAM) in robotics and vision, using Factor Graphs and Bayes Networks as the underlying computing paradigm rather than sparse matrices.
> +    '';
> +    homepage = "https://gtsam.org/";
> +    changelog = "https://github.com/borglab/gtsam/releases/tag/${finalAttrs.version}";
> +    license = lib.licenses.bsd3;

Those 2 libraries now come from nixpkgs but I found another lib, cephes, which is licensed as MIT: https://raw.githubusercontent.com/borglab/gtsam/refs/tags/4.3.0/gtsam/3rdparty/cephes/LICENSE.txt. So the dual license will have to stay.

(https://github.com/borglab/gtsam/issues/2941)
