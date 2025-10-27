From: "alycda" <alycda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tracy: 0.11.1 -> 0.12.2
Date: Mon, 27 Oct 2025 04:43:41 +0000
Message-ID: <456083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456083
X-GitHub-Login: alycda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Description of changes

Update tracy profiler from 0.11.1 to 0.12.2.

##### Upstream changes

- Release notes: https://github.com/wolfpld/tracy/releases/tag/v0.12.2
- v0.12.0 adds flame graphs, Metal/CUDA GPU profiling, thread wakeup visualization
- v0.12.1 fixes macOS window sizing, CMake include paths
- v0.12.2 fixes git checkout builds, Wayland include paths

##### Things done

- [ ] Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux  
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] Tested basic functionality
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

---

##### Notes

- No dependency changes required
- Existing patches still apply
- Same build configuration as 0.11.1
- Homebrew update blocked by zstd FetchContent issue; Nix unaffected

---

##### Maintainer ping

cc @mpickering @nagisa

---
GitHub: https://github.com/NixOS/nixpkgs/pull/456083
base-commit: cd52148433532fb66bf0719c690bd25062a4e392
