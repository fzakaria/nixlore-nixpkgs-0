From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdk-ciel: init at 2.3.1
Date: Fri, 12 Dec 2025 16:41:53 +0000
Message-ID: <470163.rc2614898245@nixpkgs.nixlore.dev>
In-Reply-To: <470163.patch.867433dc45aa@nixpkgs.nixlore.dev>
References: <470163@nixpkgs.nixlore.dev> <470163.patch.867433dc45aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470163#discussion_r2614898245
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdk-ciel/package.nix b/pkgs/by-name/pd/pdk-ciel/package.nix

Add this package to the list in `pkgs/top-level/python-packages.nix` which would make all python modules and `buildPythonPackage` available as top level attributes.
