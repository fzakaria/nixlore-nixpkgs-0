From: "erooke" <erooke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.roifile: init at v2025.5.10
Date: Tue, 14 Oct 2025 02:04:17 +0000
Message-ID: <435944.rc2427728017@nixpkgs.nixlore.dev>
In-Reply-To: <435944.patch.27881b792e2a@nixpkgs.nixlore.dev>
References: <435944@nixpkgs.nixlore.dev> <435944.patch.27881b792e2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435944#discussion_r2427728017
X-GitHub-Login: erooke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/roifile/default.nix b/pkgs/development/python-modules/roifile/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  pythonImportsCheck = [
> +    "roifile"
> +  ];
> +
> +  meta = {
> +    description = "Read and write ImageJ ROI format.";
> +    homepage = "https://github.com/cgohlke/roifile";

```suggestion
    homepage = "https://github.com/cgohlke/roifile";
    changelog = "https://github.com/cgohlke/roifile/blob/master/CHANGES.rst";
```
