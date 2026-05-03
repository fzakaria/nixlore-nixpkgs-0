From: "activexray" <activexray@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] casacpp, libsakura, python3Packages.{casaconfig,casatools,casatasks}: init; casacore: update build inputs
Date: Sun, 03 May 2026 17:21:59 +0000
Message-ID: <507670.rc3178486817@nixpkgs.nixlore.dev>
In-Reply-To: <507670.rc3171961716@nixpkgs.nixlore.dev>
References: <507670@nixpkgs.nixlore.dev> <507670.rc3171961716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507670#discussion_r3178486817
X-GitHub-Login: activexray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/casatasks/default.nix b/pkgs/development/python-modules/casatasks/default.nix

I might have misunderstood this in `buildPythonPackage`. This project has *just* a setup.py that calls setuptools.setup ([here](https://open-bitbucket.nrao.edu/projects/CASA/repos/casa6/browse/casatasks/setup.py?at=CAS-13144-21)), I was under the assumption I had to other and run the hooks. Is this not right?
