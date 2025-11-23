From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libfprint-2-tod1-broadcom: 5.12.018 -> 5.15.285-5.15.010.0; libfprint-2-tod1-broadcom-cv3plus: init at 6.3.299-6.3.040.0
Date: Sun, 23 Nov 2025 02:14:25 +0000
Message-ID: <457679.rc2553707070@nixpkgs.nixlore.dev>
In-Reply-To: <457679.patch.1f36f0ffd8f4@nixpkgs.nixlore.dev>
References: <457679@nixpkgs.nixlore.dev> <457679.patch.1f36f0ffd8f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457679#discussion_r2553707070
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libfprint-2-tod1-broadcom/package.nix b/pkgs/by-name/li/libfprint-2-tod1-broadcom/package.nix
> @@ -13,13 +13,14 @@
> [...]
> -    pname = "${pname}-unpacked";
> -    inherit version;
> +  src = fetchgit {
> +    url = "git://git.launchpad.net/~oem-solutions-engineers/libfprint-2-tod1-broadcom/";
> +    branchName = "ubuntu/latest";
> +    rev = "4372071d7296f40050b67e62ab256db71bd9ea30";
> +    hash = "sha256-zJiRos0SrU1FxX8SfEnIv0cVy3snkRuTWaLy+MywF+Q=";
> +    name = "${pname}-unpacked-${version}";

```suggestion
```
we can keep the auto generated name
