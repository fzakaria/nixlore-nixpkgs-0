From: "brett" <brett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Add firewarden
Date: Wed, 28 Jan 2026 17:21:20 +0000
Message-ID: <484794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484794
X-GitHub-Login: brett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Firewarden is a bash script that wraps application launches with Firejail sandboxing, creating isolated environments with temporary filesystems. It is particularly useful for mitigating harm caused by opening potentially malicious files, such as PDFs and images.

## Metadata

- **Upstream**: https://github.com/pigmonkey/firewarden
- **License**: Unlicense (Public Domain)
- **Version**: 1.1.5
- **Platforms**: Linux only (requires firejail)

## Testing

Built and tested locally:
- [x] Package builds successfully
- [x] Binary is executable
- [x] Runtime dependencies (firejail) are correctly wrapped
- [x] Metadata is complete

## Checklist

- [x] Built on Linux
- [ ] Built on Darwin (N/A - Linux only)
- [x] Formatted with nixfmt-rfc-style
- [x] Added myself to maintainer-list.nix
- [x] No hash placeholders

---
GitHub: https://github.com/NixOS/nixpkgs/pull/484794
base-commit: 9774bb59bd3bb978cf86b38afc70f9c6d5505983
