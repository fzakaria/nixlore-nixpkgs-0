From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages.nsight_systems: nsys-ui: No such file or directory
Date: Tue, 28 Oct 2025 18:17:24 +0000
Message-ID: <445783.c3457855021@nixpkgs.nixlore.dev>
In-Reply-To: <445783@nixpkgs.nixlore.dev>
References: <445783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445783#issuecomment-3457855021
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you would, give #456514 a try. I was able to run the GUI on my Ubuntu machine and verified the shebang had been patched:

```console
$ NIXPKGS_CONFIG=~/.config/nixpkgs/config-sm_89.nix nix shell -L --impure .#legacyPackages.x86_64-linux.cudaPackages_12.nsight_systems --command nsys-ui
OpenGL version is too low (0). Falling back to Mesa software rendering.
qt.qpa.wayland: EGL not available
OpenGL version: ""
qt.qpa.wayland: EGL not available
```
