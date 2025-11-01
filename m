From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastd-exporter: init at 0-unstable-2024-04-09
Date: Sat, 01 Nov 2025 15:14:15 +0000
Message-ID: <456749.rc2483761776@nixpkgs.nixlore.dev>
In-Reply-To: <456749.patch.7234d45eb6c6@nixpkgs.nixlore.dev>
References: <456749@nixpkgs.nixlore.dev> <456749.patch.7234d45eb6c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456749#discussion_r2483761776
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fastd-exporter/package.nix b/pkgs/by-name/fa/fastd-exporter/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  pname = "fastd-exporter";
> +  version = "0-unstable-2024-04-09";
> +
> +  src = fetchFromGitHub {
> +    owner = "freifunk-darmstadt";
> +    repo = "fastd-exporter";
> +    rev = "374e4334af6661f4c91a3e83bf7ce071a2a72eca";
> +    sha256 = "sha256-0oU4+9G19XP5qtGdcfMz08T04hjcoXX/O+FkaUPxzXE=";

`sha256 =` is deprecated, IIRC, so:


```suggestion
    hash = "sha256-0oU4+9G19XP5qtGdcfMz08T04hjcoXX/O+FkaUPxzXE=";
```
