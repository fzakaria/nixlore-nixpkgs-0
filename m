From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ltfs: init at 2.4.9.1-10524
Date: Sat, 15 Aug 2026 18:40:12 +0000
Message-ID: <509379.rc3789999645@nixpkgs.nixlore.dev>
In-Reply-To: <509379.patch.517864358cd0@nixpkgs.nixlore.dev>
References: <509379@nixpkgs.nixlore.dev> <509379.patch.517864358cd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509379#discussion_r3789999645
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260815184012._xdW2u7ZEHrqXDgHYrlh9dbMAC6J0cywF9l4tnufsSg@z>

> diff --git a/pkgs/by-name/lt/ltfs/package.nix b/pkgs/by-name/lt/ltfs/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    tag = "v${finalAttrs.version}";
> +    fetchSubmodules = true;
> +    owner = "LinearTapeFileSystem";
> +    repo = "ltfs";
> +    hash = "sha256-E3qMdZL7UF/phUjayxLGBLpDG9rDXzG5cFECY+tlNlM=";

```suggestion
    owner = "LinearTapeFileSystem";
    repo = "ltfs";
    tag = "v${finalAttrs.version}";
    fetchSubmodules = true;
    hash = "sha256-E3qMdZL7UF/phUjayxLGBLpDG9rDXzG5cFECY+tlNlM=";
```
