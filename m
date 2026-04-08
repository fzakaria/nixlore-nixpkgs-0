From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ceph: 19.2.3 -> 20.2.1
Date: Wed, 08 Apr 2026 12:02:42 +0000
Message-ID: <494583.rc3051171039@nixpkgs.nixlore.dev>
In-Reply-To: <494583.patch.3828d1e9ba63@nixpkgs.nixlore.dev>
References: <494583@nixpkgs.nixlore.dev> <494583.patch.3828d1e9ba63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583#discussion_r3051171039
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/ceph/src.nix b/pkgs/by-name/ce/ceph/src.nix
> @@ -0,0 +1,44 @@
> [...]
> +    # See: https://github.com/ceph/ceph/pull/66794
> +    (fetchurl {
> +      name = "ceph-upstream-pyo3-workaround.patch";
> +      url = "https://github.com/ceph/ceph/pull/66794.diff?full_index=1";
> +      hash = "sha256-+OrG9JpMOfZwtzAPJkBrzt+8BGKKiNjQMMpkJSHpGFo=";
> +    })
> +    # fix prometheus metrics without orchestrator
> +    # See: https://github.com/ceph/ceph/pull/65906

Merged in Ceph `v20.2.1`: https://github.com/ceph/ceph/commit/451a5e8cab1de18128d3411ab0a0ff461f485698
