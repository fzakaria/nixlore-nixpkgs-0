From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.litex-boards: init 2025.12
Date: Fri, 30 Jan 2026 14:32:54 +0000
Message-ID: <480895.rc2746593360@nixpkgs.nixlore.dev>
In-Reply-To: <480895.rc2746323450@nixpkgs.nixlore.dev>
References: <480895@nixpkgs.nixlore.dev> <480895.rc2746323450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480895#discussion_r2746593360
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pythondata-software-compiler_rt/default.nix b/pkgs/development/python-modules/pythondata-software-compiler_rt/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "pythondata-software-compiler_rt";
> +  version = "2025.12";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "litex-hub";
> +    repo = "pythondata-software-compiler_rt";

I thought that https://github.com/litex-hub/pythondata-auto exist only to distribute non-python things through PyPI. So its use outside of the `pip` ecosystem would make little sense.

Is there another reason that would make you want to reproduce this structure inside site-packages ?
