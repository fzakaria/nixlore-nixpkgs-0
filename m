From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {openonload,tcpdirect}: init at 9.0
Date: Mon, 29 Sep 2025 14:00:10 +0000
Message-ID: <443738.rc2388102017@nixpkgs.nixlore.dev>
In-Reply-To: <443738.patch.6e101e57444e@nixpkgs.nixlore.dev>
References: <443738@nixpkgs.nixlore.dev> <443738.patch.6e101e57444e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443738#discussion_r2388102017
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tc/tcpdirect/package.nix b/pkgs/by-name/tc/tcpdirect/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "tcpdirect";
> +  version = "9.0.2.45";
> +
> +  src = fetchFromGitHub {
> +    owner = "Xilinx-CNS";
> +    repo = "tcpdirect";
> +    rev = "tcpdirect-${version}";

```suggestion
    tag = "tcpdirect-${version}";
```
