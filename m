From: "dimkauzh" <dimkauzh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rfcat: disable for python >= 3.13
Date: Sat, 18 Jul 2026 09:37:07 +0000
Message-ID: <543171.rc3608101126@nixpkgs.nixlore.dev>
In-Reply-To: <543171.rc3608099037@nixpkgs.nixlore.dev>
References: <543171@nixpkgs.nixlore.dev> <543171.rc3608099037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543171#discussion_r3608101126
X-GitHub-Login: dimkauzh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rfcat/default.nix b/pkgs/development/python-modules/rfcat/default.nix
> @@ -51,5 +51,6 @@ buildPythonPackage rec {
>      license = lib.licenses.bsd3;
>      maintainers = [ ];
>      changelog = "https://github.com/atlas0fd00m/rfcat/releases/tag/v${version}";
> +    broken = true;

> It would be nice to add a summary of PR body here to motivate this change for the future maintainers.

Okidoki!
