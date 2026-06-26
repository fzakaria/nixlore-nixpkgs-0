From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-copilot-cli: 1.0.61 -> 1.0.73
Date: Fri, 26 Jun 2026 16:15:31 +0000
Message-ID: <534884.c4811350209@nixpkgs.nixlore.dev>
In-Reply-To: <534884@nixpkgs.nixlore.dev>
References: <534884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534884#issuecomment-4811350209
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

what's with the `patchelf: command not found` in the build output

```
❯ nix-build -A darwinConfigurations.Chriss-MBP.pkgs.github-copilot-cli
fetching git input 'git+file:///Users/tebriel/work/src/frodux.dev/Frodux/nixos'
warning: Git tree '/Users/tebriel/work/src/frodux.dev/Frodux/nixos' is dirty
these 2 derivations will be built:
  /nix/store/26lkhd94a3hdbi3js0kk8xd1z53fh88d-github-copilot-1.0.65-darwin-arm64.tgz.drv
  /nix/store/1587gvy66xgh2k6dgid17h7v9fykf335-github-copilot-cli-1.0.65.drv
building '/nix/store/26lkhd94a3hdbi3js0kk8xd1z53fh88d-github-copilot-1.0.65-darwin-arm64.tgz.drv'...
structuredAttrs is enabled

trying https://github.com/github/copilot-cli/releases/download/v1.0.65/github-copilot-1.0.65-darwin-arm64.tgz
  % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
                                 Dload  Upload  Total   Spent   Left   Speed
  0      0   0      0   0      0      0      0                              0
100 34.64M 100 34.64M   0      0 66.50M      0                              0
building '/nix/store/1587gvy66xgh2k6dgid17h7v9fykf335-github-copilot-cli-1.0.65.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/pbcpsfpwynfidj4kx1zfsi9y4wjizp5j-github-copilot-1.0.65-darwin-arm64.tgz
source root is package
setting SOURCE_DATE_EPOCH to timestamp 499162500 of file "package/voice-server.js"
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
Running phase: fixupPhase
checking for references to /nix/var/nix/b/4asbyj94xk4b9w8fsq2clxa19n/ in /nix/store/pf6d9mbvm9bn8lxljxggjp8gn6alrf0z-github-copilot-cli-1.0.65...
_: line 2: patchelf: command not found
_: line 2: patchelf: command not found
patching script interpreter paths in /nix/store/pf6d9mbvm9bn8lxljxggjp8gn6alrf0z-github-copilot-cli-1.0.65
/nix/store/pf6d9mbvm9bn8lxljxggjp8gn6alrf0z-github-copilot-cli-1.0.65
```
