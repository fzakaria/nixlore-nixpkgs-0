From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] .github/PULL_REQUEST_TEMPLATE: reorder checkboxes
Date: Sat, 10 Oct 2026 23:23:00 +0000
Message-ID: <572612.c6103276484@nixpkgs.nixlore.dev>
In-Reply-To: <572612@nixpkgs.nixlore.dev>
References: <572612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572612#issuecomment-6103276484
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```patch
diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
index 274e26448b8e..13698262487a 100644
--- a/.github/PULL_REQUEST_TEMPLATE.md
+++ b/.github/PULL_REQUEST_TEMPLATE.md
@@ -20,8 +20,8 @@ For new packages please briefly describe the package or provide a link to its ho
   - [ ] [Package tests] at `passthru.tests`.
   - [ ] [NixOS tests] in [nixos/tests].
   - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
+- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
 - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
-- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
 - Nixpkgs Release Notes
   - [ ] Package update: when the change is major or breaking.
 - NixOS Release Notes
```

or 

```patch
diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
index 274e26448b8e..928559f34340 100644
--- a/.github/PULL_REQUEST_TEMPLATE.md
+++ b/.github/PULL_REQUEST_TEMPLATE.md
@@ -16,12 +16,12 @@ For new packages please briefly describe the package or provide a link to its ho
   - [ ] x86_64-linux
   - [ ] aarch64-linux
   - [ ] aarch64-darwin
+- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
 - Tested, as applicable:
   - [ ] [Package tests] at `passthru.tests`.
   - [ ] [NixOS tests] in [nixos/tests].
   - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
 - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
-- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
 - Nixpkgs Release Notes
   - [ ] Package update: when the change is major or breaking.
 - NixOS Release Notes
```

?
