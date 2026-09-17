From: "techievena" <techievena@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] graft: init at 0.2.2
Date: Thu, 17 Sep 2026 11:37:03 +0000
Message-ID: <564184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564184
X-GitHub-Login: techievena
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description
graft is a local-first composition workspace. The incremental compiler is the build engine. Runtime ffmpeg is not linked; graft shells out.

Homepage: https://github.com/eonik-ai/graft
crates.io name `graft` is taken (orbitinghail storage engine); this is the eonik-ai/graft CLI.

## Things done
- [x] Built on platform: aarch64-darwin (upstream binary also on GitHub Releases)
- [ ] Built on x86_64-linux / aarch64-linux (ofborg)
- [x] Fits CONTRIBUTING.md as a new package under `pkgs/by-name/gr/graft`
- [x] `cargoLock.lockFile` from the tagged source; ffmpeg wrapped onto PATH

Please fill `meta.maintainers` if a handle is required; first-time contributor.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/564184
base-commit: 39f8a2aac86980b9862031d7a2551ae411010c99
