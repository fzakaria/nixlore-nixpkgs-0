From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qtwirediff: unbreak build
Date: Tue, 09 Jun 2026 22:03:19 +0000
Message-ID: <530110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530110
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had the patch lying around for this for some time, and finally opened a PR upstream at https://github.com/aaptel/qtwirediff/pull/14/
This commit applies the patch and fixes the build.

## Things done
- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [X] Tested basic functionality of all binary files, usually in `./result/bin/`.
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].

---
GitHub: https://github.com/NixOS/nixpkgs/pull/530110
base-commit: f9fbf8d5b7ea867085c92fdbe0581bd77f8081cf
