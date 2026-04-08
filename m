From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ceph: 19.2.3 -> 20.2.1
Date: Wed, 08 Apr 2026 12:01:48 +0000
Message-ID: <494583.rc3051166876@nixpkgs.nixlore.dev>
In-Reply-To: <494583.patch.3828d1e9ba63@nixpkgs.nixlore.dev>
References: <494583@nixpkgs.nixlore.dev> <494583.patch.3828d1e9ba63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583#discussion_r3051166876
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/ceph/src.nix b/pkgs/by-name/ce/ceph/src.nix
> @@ -0,0 +1,44 @@
> [...]
> +      name = "ceph-s3select-arrow-cpp-20.patch";
> +      url = "https://github.com/ceph/s3select/pull/169.diff?full_index=1";
> +      extraPrefix = "src/s3select/";
> +      stripLen = 1;
> +      hash = "sha256-0jn5X4jIdluCufFXWHeO6skMz6XQpliHkC1tPLK6dbk=";
> +    })
> +    # allows ceph-mgr to run on python 3.12
> +    # See: https://github.com/ceph/ceph/pull/66794

Merged in Ceph `v20.2.1`: https://github.com/ceph/ceph/commit/c6f7860272b59d5d729feab26b46bb61aa7f7e33
