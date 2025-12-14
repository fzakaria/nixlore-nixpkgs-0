From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] s3backer: 2.1.4 -> 2.1.6
Date: Sun, 14 Dec 2025 00:34:41 +0000
Message-ID: <451847.rc2616616487@nixpkgs.nixlore.dev>
In-Reply-To: <451847.patch.3e22faa1a7a5@nixpkgs.nixlore.dev>
References: <451847@nixpkgs.nixlore.dev> <451847.patch.3e22faa1a7a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451847#discussion_r2616616487
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/s3/s3backer/package.nix b/pkgs/by-name/s3/s3backer/package.nix
> @@ -4,49 +4,43 @@
> [...]
>  
>    src = fetchFromGitHub {
> -    sha256 = "sha256-QOTQsU2R68217eO2+2yZhBWtjAdkHuVRbCGv1JD0YLQ=";
> -    rev = version;
> +    hash = "sha256-bSqkgNZFevtxyaJwoVRcWWO6ZA/Ekbp2gwSJNBmjHwI=";
> +    tag = finalAttrs.version;
>      repo = "s3backer";
>      owner = "archiecobbs";

```suggestion
    owner = "archiecobbs";
    repo = "s3backer";
    tag = finalAttrs.version;
    hash = "sha256-bSqkgNZFevtxyaJwoVRcWWO6ZA/Ekbp2gwSJNBmjHwI=";
```
that was exactly the other way around than the recommended order.
