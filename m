From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.nccl: fix 2.32.3-1 hash
Date: Thu, 24 Sep 2026 16:19:43 +0000
Message-ID: <566492.c5817914608@nixpkgs.nixlore.dev>
In-Reply-To: <566492@nixpkgs.nixlore.dev>
References: <566492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566492#issuecomment-5817914608
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No. The repo has a export-subst'd file https://github.com/NVIDIA/nccl/blob/v2.32.3-1/bindings/nccl4py/.gitattributes

To work around see examples:

https://github.com/NixOS/nixpkgs/blob/57aa3c945f007230da35f1e6c85f8729f02333d9/pkgs/development/python-modules/ansible-compat/default.nix#L29-L38

https://github.com/NixOS/nixpkgs/blob/57aa3c945f007230da35f1e6c85f8729f02333d9/pkgs/by-name/st/step-ca/package.nix#L18-L28
