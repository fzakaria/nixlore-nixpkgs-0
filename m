From: "roamingparrot" <roamingparrot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixedit: init at 0.1.0
Date: Fri, 20 Mar 2026 20:00:38 +0000
Message-ID: <501736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501736
X-GitHub-Login: roamingparrot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Description

nixedit is a terminal-based user interface for editing NixOS configuration files and managing packages. It provides:

- **Multi-file configuration support** - Follows imports and resolves relative paths
- **Package search** - Search nixpkgs using `nix-env -qaP`  
- **Smart syntax detection** - Auto-detects `with pkgs;` vs `pkgs.` patterns
- **Safe package removal** - Preserves formatting when editing files
- **Automatic rebuild integration** - Runs `nixos-rebuild switch` after changes
- **Duplicate detection** - Prevents adding packages twice
- **Syntax validation** - Validates Nix syntax with `nix-instantiate --parse` before rebuilding

## Motivation

Managing packages across multiple NixOS configuration files can be tedious when configurations are split into modules. nixedit provides a unified TUI view of all packages and handles the complexity of multi-file configurations automatically.

## Testing

```bash
nix-build -A nixedit
```

Successfully tested on NixOS 25.05.

## Checklist

- [x] Built locally
- [x] Tested on NixOS  
- [x] No network access during build
- [x] All dependencies declared
- [x] Meta attributes set (description, license, platforms, mainProgram)
- [x] Binary name matches directory (`nixedit`)
- [x] Uses `pkgs/by-name` structure

## Links

- Repository: https://github.com/roamingparrot/nixos-config-manager
- Release: https://github.com/roamingparrot/nixos-config-manager/releases/tag/v0.1.0

---
GitHub: https://github.com/NixOS/nixpkgs/pull/501736
base-commit: a6154a266f989d3c7be89c26cf5473ae73e2f897
