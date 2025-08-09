From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.3.3 -> 6.4.3
Date: Sat, 09 Aug 2025 02:15:33 +0000
Message-ID: <427944.rc2264201355@nixpkgs.nixlore.dev>
In-Reply-To: <427944.patch.05ddfcff656c@nixpkgs.nixlore.dev>
References: <427944@nixpkgs.nixlore.dev> <427944.patch.05ddfcff656c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427944#discussion_r2264201355
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
> @@ -613,7 +620,8 @@ buildPythonPackage rec {
>    # Tests take a long time and may be flaky, so just sanity-check imports
>    doCheck = false;
>  
> -  pythonImportsCheck = [ "torch" ];

🛑
