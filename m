From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s_1_31: 1.31.10+k3s1 -> 1.31.11+k3s1
Date: Fri, 01 Aug 2025 21:06:16 +0000
Message-ID: <429505.rc2248869354@nixpkgs.nixlore.dev>
In-Reply-To: <429505.patch.fea646fb9dd4@nixpkgs.nixlore.dev>
References: <429505@nixpkgs.nixlore.dev> <429505.patch.fea646fb9dd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429505#discussion_r2248869354
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3s/1_31/images-versions.json b/pkgs/applications/networking/cluster/k3s/1_31/images-versions.json
> @@ -1,18 +1,6 @@
> [...]
> -    "url": "https://github.com/k3s-io/k3s/releases/download/v1.31.10%2Bk3s1/k3s-airgap-images-arm64.tar.zst",
> -    "sha256": "4e34adcadba448524851d8b1ea98bc918105eb7b1717c7d8cb8866749373b060"
> -  },
> -  "images-list": {
> -    "url": "https://github.com/k3s-io/k3s/releases/download/v1.31.10%2Bk3s1/k3s-images.txt",
> -    "sha256": "ebe55bbef8ec772071bf736c9671e444aa31ac259e86bfb65180d2405b314c5e"
> +  "": {
> +    "url": "",

```suggestion
    "url": "",
```
Likely an issue in update script.
(Replicated issue locally.)
