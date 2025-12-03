From: "andrew-isakov" <andrew-isakov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] citrix_workspace: 25.05 -> 25.08.10
Date: Wed, 03 Dec 2025 15:41:30 +0000
Message-ID: <464965.c3607472381@nixpkgs.nixlore.dev>
In-Reply-To: <464965@nixpkgs.nixlore.dev>
References: <464965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464965#issuecomment-3607472381
X-GitHub-Login: andrew-isakov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/464965#issuecomment-3607458567
https://github.com/user-attachments/assets/907be3cd-0d12-420f-8c18-0e4334e000f8
https://github.com/user-attachments/assets/01741545-96f2-452c-80d3-4020d9f995b4
```
 cat ~/.shells/citrix_workspace.nix 
# shell.nix
let
  # We pin to a specific nixpkgs commit for reproducibility.
  # Last updated: 2024-04-29. Check for new commits at https://status.nixos.org.
  pkgs = import (fetchTarball "https://github.com/wolfgangwalther/nixpkgs/archive/24743f0e6768101b97498b78511cd508641aad77.tar.gz") {};

in pkgs.mkShell {
    packages = with pkgs; [
      citrix_workspace
    ];
}
```
nix-shell ~/.shells/citrix_workspace.nix
im use kwin_wayland
