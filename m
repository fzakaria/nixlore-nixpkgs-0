From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s_1_30: 1.30.14+k3s1 -> 1.30.14+k3s2
Date: Sun, 03 Aug 2025 14:45:49 +0000
Message-ID: <430620.rc2250006349@nixpkgs.nixlore.dev>
In-Reply-To: <430620.patch.29d9e0a64a9c@nixpkgs.nixlore.dev>
References: <430620@nixpkgs.nixlore.dev> <430620.patch.29d9e0a64a9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430620#discussion_r2250006349
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3s/1_30/images-versions.json b/pkgs/applications/networking/cluster/k3s/1_30/images-versions.json
> @@ -1,18 +1,6 @@
> [...]
> -    "url": "https://github.com/k3s-io/k3s/releases/download/v1.30.14%2Bk3s1/k3s-airgap-images-arm64.tar.zst",
> -    "sha256": "7edb77c4c586f661b9bf156aea4f5d35b5b390a315bae11140f425cd3ed729eb"
> -  },
> -  "images-list": {
> -    "url": "https://github.com/k3s-io/k3s/releases/download/v1.30.14%2Bk3s1/k3s-images.txt",
> -    "sha256": "ebe55bbef8ec772071bf736c9671e444aa31ac259e86bfb65180d2405b314c5e"
> +  "": {
> +    "url": "",

```suggestion
  "": {
    "url": "",
```
bad
