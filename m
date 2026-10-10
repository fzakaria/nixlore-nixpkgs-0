From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] .github/PULL_REQUEST_TEMPLATE: reorder checkboxes
Date: Sat, 10 Oct 2026 23:27:17 +0000
Message-ID: <572612.c6103308763@nixpkgs.nixlore.dev>
In-Reply-To: <572612@nixpkgs.nixlore.dev>
References: <572612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572612#issuecomment-6103308763
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

or even
```patch
diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
index 274e26448b8e..80c0ee4e3599 100644
--- a/.github/PULL_REQUEST_TEMPLATE.md
+++ b/.github/PULL_REQUEST_TEMPLATE.md
@@ -12,6 +12,7 @@ For new packages please briefly describe the package or provide a link to its ho
 
 - [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
 - [ ] Follows the [automation/AI policy].
+- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
 - Built on platform:
   - [ ] x86_64-linux
   - [ ] aarch64-linux
@@ -21,7 +22,6 @@ For new packages please briefly describe the package or provide a link to its ho
   - [ ] [NixOS tests] in [nixos/tests].
   - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
 - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
-- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
 - Nixpkgs Release Notes
   - [ ] Package update: when the change is major or breaking.
 - NixOS Release Notes
```
