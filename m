From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linux-msm: init packages to support mobile linux
Date: Mon, 24 Nov 2025 18:51:53 +0000
Message-ID: <462279.rc2557357050@nixpkgs.nixlore.dev>
In-Reply-To: <462279.patch.d5a1a1e23969@nixpkgs.nixlore.dev>
References: <462279@nixpkgs.nixlore.dev> <462279.patch.d5a1a1e23969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462279#discussion_r2557357050
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qm/qmic/package.nix b/pkgs/by-name/qm/qmic/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "qmic";
> +  version = "1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "linux-msm";
> +    repo = "qmic";
> +    rev = "v${finalAttrs.version}";

This should be tag = but this is minor
