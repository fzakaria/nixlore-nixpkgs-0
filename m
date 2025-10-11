From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tt-topology: init at 1.2.13
Date: Sat, 11 Oct 2025 16:45:58 +0000
Message-ID: <444742.rc2423042480@nixpkgs.nixlore.dev>
In-Reply-To: <444742.rc2423039263@nixpkgs.nixlore.dev>
References: <444742@nixpkgs.nixlore.dev> <444742.rc2423039263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444742#discussion_r2423042480
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tt-topology/default.nix b/pkgs/development/python-modules/tt-topology/default.nix

Ok, then you should move it completely to `pkgs/by-name` and use `python3Packages.buildPythonApplication`.
See https://github.com/NixOS/nixpkgs/blob/cecd6092895737d597cf3090a45bc4cd0da8b756/pkgs/by-name/py/pyditz/package.nix for example.
