From: "isac322" <isac322@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] krema: init at 0.13.0
Date: Tue, 06 Oct 2026 03:34:59 +0000
Message-ID: <570731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570731
X-GitHub-Login: isac322
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds Krema 0.13.0, a dock for KDE Plasma 6 on Wayland, and registers its upstream author as package maintainer.

- Homepage: https://krema.bhyoo.com/
- Source: https://github.com/isac322/krema
- Release notes: https://github.com/isac322/krema/blob/v0.13.0/CHANGELOG.md

The package uses the existing Qt 6/KDE packages and Qt wrapping hook. `spirv-tools` is a native build dependency because upstream requests optimized shaders through `qt6_add_shaders(OPTIMIZED)`.

## Verification

- Confirmed the v0.13.0 release tag and computed the fixed-output source hash used by `fetchFromGitHub`.
- `nixfmt-rfc-style --check pkgs/by-name/kr/krema/package.nix` passed.
- Evaluated the aarch64-linux Krema derivation successfully.
- A full Linux package build remains pending in CI because this local host does not have a Linux builder.

## Automation disclosure

The package and commit messages were prepared with omp using `anthropic/claude-opus-5-5` and `openai-codex/gpt-6.1-sol`, as recorded in the `Assisted-by:` commit trailers. Automated checks consisted of source hash verification, nixfmt, and Linux derivation evaluation.

## Things done

- Built with Nix on a supported Linux platform: [ ]
- Tested basic functionality of the binary: [ ]
- Ran `nixpkgs-review`: [ ]
- Fits `CONTRIBUTING.md`, `pkgs/README.md`, `maintainers/README.md` and other READMEs: [x]
- Follows the automation/AI policy: [x]

---
GitHub: https://github.com/NixOS/nixpkgs/pull/570731
base-commit: 726becdefa58c7fa73e8ed6d2bec27401dbad574
