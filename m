From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-nsight-{compute, systems}: init at {2026.2.1.6, 2026.3.1.157-3804839}
Date: Wed, 11 Nov 2026 23:18:57 +0000
Message-ID: <547752.rc4544307827@nixpkgs.nixlore.dev>
In-Reply-To: <547752.patch.38c077445fcd@nixpkgs.nixlore.dev>
References: <547752@nixpkgs.nixlore.dev> <547752.patch.38c077445fcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547752#discussion_r4544307827
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nv/nvidia-nsight-compute/package.nix b/pkgs/by-name/nv/nvidia-nsight-compute/package.nix

Use of overrideAttrs in Nixpkgs is discouraged (https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#overrideattrs-and-overridepythonattrs) please use `lib.extendMkDerivation` instead (https://github.com/NixOS/nixpkgs/blob/136efcc4da2a776ecf6c0655df8bbf05fae75ac3/lib/customisation.nix#L858:C3).
