From: "oskarwires" <oskarwires@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cocotb-bus: 0.2.1 -> unstable-2025-11-03
Date: Fri, 07 Nov 2025 23:22:57 +0000
Message-ID: <458167.rc2505825393@nixpkgs.nixlore.dev>
In-Reply-To: <458167.rc2505821964@nixpkgs.nixlore.dev>
References: <458167@nixpkgs.nixlore.dev> <458167.rc2505821964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458167#discussion_r2505825393
X-GitHub-Login: oskarwires
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cocotb-bus/default.nix b/pkgs/development/python-modules/cocotb-bus/default.nix
> @@ -31,6 +28,6 @@ buildPythonPackage rec {
>      description = "Pre-packaged testbenching tools and reusable bus interfaces for cocotb";
>      homepage = "https://github.com/cocotb/cocotb-bus";
>      license = licenses.bsd3;
> -    maintainers = with maintainers; [ prusnak ];
> +    maintainers = with maintainers; [ oskarwires ];

Yes, this was intentional. They requested to be removed in this comment: https://github.com/NixOS/nixpkgs/pull/458167#issuecomment-3485960778
