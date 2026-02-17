From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waypaper: 2.7 -> 2.7-unstable-2026-01-13
Date: Tue, 17 Feb 2026 10:25:21 +0000
Message-ID: <490654.rc2816195256@nixpkgs.nixlore.dev>
In-Reply-To: <490654.patch.dfee54315aab@nixpkgs.nixlore.dev>
References: <490654@nixpkgs.nixlore.dev> <490654.patch.dfee54315aab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490654#discussion_r2816195256
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waypaper/package.nix b/pkgs/by-name/wa/waypaper/package.nix
> @@ -10,22 +10,24 @@
>  
>  python3Packages.buildPythonApplication (finalAttrs: {
>    pname = "waypaper";
> -  version = "2.7";
> +  version = "2.7-unstable-2026-02-16";

The date should be the date that the commit being used was made upstream.
```suggestion
  version = "2.7-unstable-2026-01-13";
```

Reference: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning

> If a package is a commit from a repository without a version assigned, then the version attribute should be the latest upstream version preceding that commit, followed by -unstable- and the date of the (fetched) commit. The date must be in "YYYY-MM-DD" format.
