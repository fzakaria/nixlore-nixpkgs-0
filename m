From: "tonybutt" <tonybutt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] color-lsp: init at 0.2.2
Date: Mon, 19 Jan 2026 16:44:54 +0000
Message-ID: <481689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481689
X-GitHub-Login: tonybutt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description                                                                                                             
                                                                                                                             
  Add color-lsp, a Language Server Protocol implementation for highlighting colors in documents. Supports HEX, RGB, HSL, and 
  named color formats.                                                                                                       
                                                                                                                             
  ## Things done                                                                                                             
                                                                                                                             
  - [x] Built on platform(s)                                                                                                 
    - [x] x86_64-linux                                                                                                       
  - [x] For new packages: added to `pkgs/by-name`                                                                            
  - [x] Tested via `nix-build -A color-lsp`                                                                                  
  - [x] Added myself to maintainers list                                                                                     
  - [ ] Tested via `nixos-rebuild` (not applicable - not a NixOS module)                                                     
  - [ ] Tested via `nix-darwin` (not applicable)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/481689
base-commit: 067a43b7c07c7fb8f8c934ed56cb0ee10017d223
