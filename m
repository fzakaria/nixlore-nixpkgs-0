From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.litex-boards: init 2025.12
Date: Fri, 30 Jan 2026 13:02:28 +0000
Message-ID: <480895.rc2746164955@nixpkgs.nixlore.dev>
In-Reply-To: <480895.patch.a41cb8d58b10@nixpkgs.nixlore.dev>
References: <480895@nixpkgs.nixlore.dev> <480895.patch.a41cb8d58b10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480895#discussion_r2746164955
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pythondata-software-picolibc/default.nix b/pkgs/development/python-modules/pythondata-software-picolibc/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  build-system = [
> +    setuptools
> +  ];
> +
> +  meta = {
> +    description = "Python module containing data files for picolibc software (for use with LiteX)";
> +    homepage = "https://github.com/litex-hub/pythondata-software-picolibc";
> +    maintainers = with lib.maintainers; [ RossComputerGuy ];

license is missing
