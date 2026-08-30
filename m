From: "LexiBigCheese" <LexiBigCheese@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot find Color scheme configuration on KDE Plasma
Date: Sun, 30 Aug 2026 16:47:37 +0000
Message-ID: <558101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/558101
X-GitHub-Login: LexiBigCheese
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

https://github.com/user-attachments/assets/bba66c71-3276-4e55-a5da-7e3a08f24be3

where'd color go?

## Steps To Reproduce
```nix
{pkgs, ...}:
{
services.displayManager.sddm.enable = true;
services.desktopManager.plasma6.enable = true;
environment.systemPackages = with pkgs; [
    kdePackages.oxygen
    kdePackages.oxygen-icons
    kdePackages.oxygen-sounds
];
}
```
## Expected behavior

Color scheme configuration to be accessible

## Metadata

`nix-env (Nix) 2.34.8`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/558101
