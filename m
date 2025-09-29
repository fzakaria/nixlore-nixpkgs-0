From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {openonload,tcpdirect}: init at 9.0
Date: Mon, 29 Sep 2025 13:59:08 +0000
Message-ID: <443738.rc2388097837@nixpkgs.nixlore.dev>
In-Reply-To: <443738.patch.95c6ad063d28@nixpkgs.nixlore.dev>
References: <443738@nixpkgs.nixlore.dev> <443738.patch.95c6ad063d28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443738#discussion_r2388097837
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openonload/package.nix b/pkgs/by-name/op/openonload/package.nix
> @@ -0,0 +1,158 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "openonload";
> +  version = "9.0.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "Xilinx-CNS";
> +    repo = "onload";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
