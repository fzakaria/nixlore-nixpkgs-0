From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s_1_32: 1.32.6+k3s1 -> 1.32.7+k3s1
Date: Tue, 05 Aug 2025 11:31:30 +0000
Message-ID: <431080.rc2254064958@nixpkgs.nixlore.dev>
In-Reply-To: <431080.patch.a5813a7b517d@nixpkgs.nixlore.dev>
References: <431080@nixpkgs.nixlore.dev> <431080.patch.a5813a7b517d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431080#discussion_r2254064958
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3s/1_32/images-versions.json b/pkgs/applications/networking/cluster/k3s/1_32/images-versions.json
> @@ -1,18 +1,6 @@
> [...]
> -    "url": "https://github.com/k3s-io/k3s/releases/download/v1.32.6%2Bk3s1/k3s-airgap-images-arm64.tar.zst",
> -    "sha256": "cff2d5270b5702b5813f662af7e1f0a741ea3a1052cc81629de6eee1d5a767bd"
> -  },
> -  "images-list": {
> -    "url": "https://github.com/k3s-io/k3s/releases/download/v1.32.6%2Bk3s1/k3s-images.txt",
> -    "sha256": "637ccb5f5a8f4a7d13991cb3060f05b8c7c46e7351e0edae351f9ad23bb51631"
> +  "": {
> +    "url": "",

```suggestion
    "url": "",
```

bad
