From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomacs: fix darwin build
Date: Fri, 04 Sep 2026 15:34:03 +0000
Message-ID: <559936.c5542823171@nixpkgs.nixlore.dev>
In-Reply-To: <559936@nixpkgs.nixlore.dev>
References: <559936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559936#issuecomment-5542823171
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently running seems to fail with
```
Termination Reason:  Namespace DYLD, Code 1, Library missing
Library not loaded: @rpath/libnomacsCore-3.23.3.dylib
Referenced from: <2FEA04F6-7FD9-3A24-BC38-E0E2D5EC2AA7> /Volumes/VOLUME/*/nomacs.app/Contents/MacOS/.nomacs-wrapped
Reason: tried: '/nix/store/vagvsxylcx1wcjn0ina685rlrcm99rv3-nomacs-3.23.3/Applications/nomacs.app/Contents/Frameworks/libnomacsCore-3.23.3.dylib' (cannot link against a main executable '/nix/store/vagvsxylcx1wcjn0ina685rlrcm99rv3-nomacs-3.23.3/Applications/nomacs.app/Contents/Frameworks/libnomacsCore-3.23.3.dylib'), '/nix/store/vagvsxylcx1wcjn0ina685rlrcm99rv3-nomacs-3.23.3/Applications/nomacs.app/Contents/Frameworks/libnomacsCore-3.23.3.dylib' (cannot link against a main executable '/nix/store/vagvsxylcx1wcjn0ina685rlrcm99rv3-nomacs-3.23.3/Applications/nomacs.app/Contents/Frameworks/libnomacsCore-3.23.3.dylib')
(terminated at launch; ignore backtrace)
```
I don't really know how to read macos linker errors though, and my googling is unfruitful
