From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] shinestacker: init at 1.16.2
Date: Tue, 07 Apr 2026 00:59:55 +0000
Message-ID: <498415.rc3042376102@nixpkgs.nixlore.dev>
In-Reply-To: <498415.patch.524ff2f7c6e0@nixpkgs.nixlore.dev>
References: <498415@nixpkgs.nixlore.dev> <498415.patch.524ff2f7c6e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498415#discussion_r3042376102
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/psdtags/default.nix b/pkgs/development/python-modules/psdtags/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  pythonImportsCheck = [
> +    "psdtags"
> +  ];
> +
> +  meta = {
> +    description = "Read and write layered TIFF ImageSourceData and ImageResources tags";
> +    homepage = "https://pypi.org/project/psdtags";

```suggestion
    homepage = "https://github.com/cgohlke/psdtags";
```
