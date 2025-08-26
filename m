From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multiqc: 1.29 -> 1.30
Date: Tue, 26 Aug 2025 18:57:02 +0000
Message-ID: <433130.rc2301866093@nixpkgs.nixlore.dev>
In-Reply-To: <433130.patch.cea6a8bfa5db@nixpkgs.nixlore.dev>
References: <433130@nixpkgs.nixlore.dev> <433130.patch.cea6a8bfa5db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433130#discussion_r2301866093
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/multiqc/package.nix b/pkgs/by-name/mu/multiqc/package.nix
> @@ -8,27 +8,28 @@
> [...]
> -  };
> -in
>  python3Packages.buildPythonApplication rec {
>    pname = "multiqc";
> -  version = "1.29";
> -  pyproject = true;
> +  version = "1.30";
> +  format = "setuptools";

please revert back to `pyproject = true;`, we intend to remove `format`
