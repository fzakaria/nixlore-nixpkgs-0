From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: 1.33.2+k3s1 -> 1.33.3+k3s1
Date: Fri, 01 Aug 2025 21:04:52 +0000
Message-ID: <429806.rc2248867826@nixpkgs.nixlore.dev>
In-Reply-To: <429806.patch.520020f0409a@nixpkgs.nixlore.dev>
References: <429806@nixpkgs.nixlore.dev> <429806.patch.520020f0409a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429806#discussion_r2248867826
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3s/1_33/images-versions.json b/pkgs/applications/networking/cluster/k3s/1_33/images-versions.json
> @@ -1,18 +1,6 @@
> [...]
> -    "url": "https://github.com/k3s-io/k3s/releases/download/v1.33.2%2Bk3s1/k3s-airgap-images-arm64.tar.zst",
> -    "sha256": "3f2b8c54702018362c24266daaa39b582742c8612cf16ac53c04fb778193884b"
> -  },
> -  "images-list": {
> -    "url": "https://github.com/k3s-io/k3s/releases/download/v1.33.2%2Bk3s1/k3s-images.txt",
> -    "sha256": "637ccb5f5a8f4a7d13991cb3060f05b8c7c46e7351e0edae351f9ad23bb51631"
> +  "": {
> +    "url": "",

```suggestion
  "": {
    "url": "",
```

Something is off. [In update script likely]
(Replicated issue locally.)
