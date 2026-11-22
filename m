From: "FerranAD" <FerranAD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] firecracker: use system aws-lc
Date: Sun, 22 Nov 2026 20:20:29 +0000
Message-ID: <591832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591832
X-GitHub-Login: FerranAD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Firecracker’s `aws-lc-sys` dependency now expects a system copy of AWS-LC under the nixpkgs Cargo hook. Add `aws-lc` and `pkg-config` so it can find the library, and remove the bindgen workaround and C patch for the bundled copy.

Refs #570938 

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin

---
GitHub: https://github.com/NixOS/nixpkgs/pull/591832
base-commit: 90cb4d2bf75e518fc2eeb72d7bfc3b63623ce962
