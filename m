From: "jon-garmilla-dev" <jon-garmilla-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] aws-iam-authenticator: 0.7.11 -> 0.7.24
Date: Sat, 21 Nov 2026 11:01:42 +0000
Message-ID: <591243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591243
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update __aws-iam-authenticator__ from 0.7.11 to 0.7.24.

- Set `env.GOWORK = "off"` (required because `go.work` was added in 0.7.24).
- Update `vendorHash`.
- 
### Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
- Tested:
  - [x] Built locally with `nix-build -A aws-iam-authenticator`.
  - [x] Verified binary with `./result/bin/aws-iam-authenticator version`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/591243
base-commit: 347f282da020edeb5b9b2e62cf6d604e2d261221
