From: "axodentally" <axodentally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.rust-lang.rust-analyzer: 0.3.2593 -> 0.3.2803
Date: Tue, 03 Mar 2026 14:26:39 +0000
Message-ID: <495088.c3991437414@nixpkgs.nixlore.dev>
In-Reply-To: <495088@nixpkgs.nixlore.dev>
References: <495088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495088#issuecomment-3991437414
X-GitHub-Login: axodentally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review from above produced the error:
```
rust-analyzer> Running phase: fixupPhase
rust-analyzer> shrinking RPATHs of ELF executables and libraries in /nix/store/vy9xnayi1yisfys52n8b7yssmbgs9jzg-rust-analyzer-0.3.2803.vsix-npm-deps
rust-analyzer> checking for references to /nix/build/nix-9519-192157921/ in /nix/store/vy9xnayi1yisfys52n8b7yssmbgs9jzg-rust-analyzer-0.3.2803.vsix-npm-deps...
rust-analyzer> patching script interpreter paths in /nix/store/vy9xnayi1yisfys52n8b7yssmbgs9jzg-rust-analyzer-0.3.2803.vsix-npm-deps
error: hash mismatch in fixed-output derivation '/nix/store/i9l5mqmcrx77xkbgd8h45j953vjmqwqz-rust-analyzer-0.3.2803.vsix-npm-deps.drv':
         specified: sha256-fV4Z3jj+v56A7wbIEYhVAPVuAMqMds5xSe3OetWAsbw=
            got:    sha256-rg4ARGB9NzI8rxEOONWq+mwSG9hd3yyFRhOUomMLN6w=
error: Cannot build '/nix/store/brsf11997k84r9w2skvj0r2l44m2nywa-rust-analyzer-0.3.2803.vsix.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/61b67nhdkj9qpcyjrgl5j107l13gij40-rust-analyzer-0.3.2803.vsix
error: Build failed due to failed dependency
error: Cannot build '/nix/store/4971vnnqdb6wiraln27ghbqvv62g0j73-vscode-extension-rust-analyzer-0.3.2803.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/4m6kzz0apxjwmis2w0nk2smyh1rcr89n-vscode-extension-rust-analyzer-0.3.2803
error: Build failed due to failed dependency
error: Cannot build '/nix/store/4ij26l83sn5aw19afckvxkzqr8lilsih-review-shell.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/ya65b1lq25nr7smjzsyzrm2rijvhgz8s-review-shell
error: Build failed due to failed dependency
1 package failed to build:
vscode-extensions.rust-lang.rust-analyzer
```
while building the package
