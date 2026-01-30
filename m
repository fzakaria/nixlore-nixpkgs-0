From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.litex-boards: init 2025.12
Date: Fri, 30 Jan 2026 13:37:31 +0000
Message-ID: <480895.rc2746337878@nixpkgs.nixlore.dev>
In-Reply-To: <480895.patch.a41cb8d58b10@nixpkgs.nixlore.dev>
References: <480895@nixpkgs.nixlore.dev> <480895.patch.a41cb8d58b10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480895#discussion_r2746337878
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pythondata-software-picolibc/default.nix b/pkgs/development/python-modules/pythondata-software-picolibc/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "pythondata-software-picolibc";
> +  version = "2025.12";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "litex-hub";
> +    repo = "pythondata-software-picolibc";

same as compiler-rt : we already have a proper version of picolibc
