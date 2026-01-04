From: "DroidCoil" <DroidCoil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Build Failures with CMake 4
Date: Sun, 04 Jan 2026 10:57:20 +0000
Message-ID: <445447.c3707971749@nixpkgs.nixlore.dev>
In-Reply-To: <445447@nixpkgs.nixlore.dev>
References: <445447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445447#issuecomment-3707971749
X-GitHub-Login: DroidCoil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Sigmanificient 
Sorry, looks like a few things got missed on the Dwarf Fortress package.
https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/games/dwarf-fortress/dfhack/default.nix
https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/games/dwarf-fortress/dwarf-therapist/default.nix

Checked the rest of things and I don't think any other cmake bits were missed. 

For testing:
    (dwarf-fortress-packages.dwarf-fortress_0_47_05.override {
      enableDFHack = true;
      enableTWBT = true;
      enableSoundSense = true;
      enableStoneSense = true;
      enableDwarfTherapist = true;
    })
