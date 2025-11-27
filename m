From: "hulr" <hulr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iwe: 0.0.33 -> 0.0.56
Date: Thu, 27 Nov 2025 20:29:55 +0000
Message-ID: <461711.c3587206438@nixpkgs.nixlore.dev>
In-Reply-To: <461711@nixpkgs.nixlore.dev>
References: <461711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461711#issuecomment-3587206438
X-GitHub-Login: hulr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@uninsane Building it locally works for me, could you please try again on your end? I can't run `nixpkgs-review` on my system because it eats up all my available memory and crashes.

```
...
Finished cargoCheckHook
checkPhase completed in 1 minutes 45 seconds
Running phase: installPhase
Executing cargoInstallHook
Finished cargoInstallHook
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/6i1n04pbkr224lvq974r11s04034p8ps-iwe-0.0.56
shrinking /nix/store/6i1n04pbkr224lvq974r11s04034p8ps-iwe-0.0.56/bin/iwes
shrinking /nix/store/6i1n04pbkr224lvq974r11s04034p8ps-iwe-0.0.56/bin/iwe
checking for references to /build/ in /nix/store/6i1n04pbkr224lvq974r11s04034p8ps-iwe-0.0.56...
patching script interpreter paths in /nix/store/6i1n04pbkr224lvq974r11s04034p8ps-iwe-0.0.56
stripping (with command strip and flags -S -p) in  /nix/store/6i1n04pbkr224lvq974r11s04034p8ps-iwe-0.0.56/bin
Running phase: installCheckPhase
Executing versionCheckPhase
Successfully managed to find version 0.0.56 in the output of the command /nix/store/6i1n04pbkr224lvq974r11s04034p8ps-iwe-0.0.56/bin/iwe --version
iwe 0.0.56
Finished versionCheckPhase
no Makefile or custom installCheckPhase, doing nothing
/nix/store/6i1n04pbkr224lvq974r11s04034p8ps-iwe-0.0.56
```
