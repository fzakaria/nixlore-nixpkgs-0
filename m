From: "DroidCoil" <DroidCoil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Build Failures with CMake 4
Date: Sat, 03 Jan 2026 05:10:51 +0000
Message-ID: <445447.c3706747612@nixpkgs.nixlore.dev>
In-Reply-To: <445447@nixpkgs.nixlore.dev>
References: <445447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445447#issuecomment-3706747612
X-GitHub-Login: DroidCoil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for a "X isn't working" but I have found one that has been missed, however the package itself is too complicated for me to find the path to fix on it.

The package is the Dwarf Fortress wrapper when using an older version:
dwarf-fortress-packages.dwarf-fortress_0_47_05

It appears to be caused by dwarffortress-unfuck as well as dfhack, however this package is pretty complicated and I have not been able to resolve it myself. 

Hoping to at least get this on the radar since it seems to not be reported by the current checks and no one else appears to have discovered it yet.
