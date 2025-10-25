From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] watchgha: init at 2.4.2
Date: Sat, 25 Oct 2025 08:51:25 +0000
Message-ID: <453872.rc2462672478@nixpkgs.nixlore.dev>
In-Reply-To: <453872.patch.af9e231e168b@nixpkgs.nixlore.dev>
References: <453872@nixpkgs.nixlore.dev> <453872.patch.af9e231e168b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453872#discussion_r2462672478
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/watchgha/package.nix b/pkgs/by-name/wa/watchgha/package.nix
> @@ -0,0 +1,43 @@
> +{
> +  lib,
> +  python3Packages,
> +  fetchPypi,
> +}:
> +with python3Packages;

```suggestion
```
This is definitely an abuse of with. I don't think rec should be used at any time.
