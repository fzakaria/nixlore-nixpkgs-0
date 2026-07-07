From: "kirksw" <kirksw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] proton-pass-cli: fix updateScript path
Date: Tue, 07 Jul 2026 07:50:46 +0000
Message-ID: <539184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539184
X-GitHub-Login: kirksw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary
- make `proton-pass-cli` updateScript write to the checked-in `versions.json` via an absolute store path

## Testing
- nix build .#proton-pass-cli --no-link

---
GitHub: https://github.com/NixOS/nixpkgs/pull/539184
base-commit: 50123dbae72f8013b10f555b6010e01f9f68ef46
