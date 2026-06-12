From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.mace-torch: init at 0.3.16
Date: Fri, 12 Jun 2026 23:26:17 +0000
Message-ID: <530757.rc3406740898@nixpkgs.nixlore.dev>
In-Reply-To: <530757.rc3405421994@nixpkgs.nixlore.dev>
References: <530757@nixpkgs.nixlore.dev> <530757.rc3405421994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530757#discussion_r3406740898
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-hostlist/default.nix b/pkgs/development/python-modules/python-hostlist/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +}:
> +buildPythonPackage (finalAttrs: {
> +  pname = "python-hostlist";
> +  version = "2.3.0";
> +  pyproject = true;
> +  __structuredAttrs = true;
> +
> +  src = fetchgit {

You're right! After checking, their git doesn't have any tags for recent version. So I went with the tarball.
I was able to drop the manual VERSION patch too.
