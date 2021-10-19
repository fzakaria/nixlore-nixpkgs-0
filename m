From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] treewide: rename fetchzip -> fetchArchive
Date: Tue, 19 Oct 2021 11:42:01 +0000
Message-ID: <142204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142204
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After 2 years of using nix, I finally learn that there actually is a nixpkgs alternative for `builtins.fetchTarball`.
This is way too late and the root cause is a naming issue which I want to fix with this PR.

Done:
  - add alias `pkgs.fetcharchive` for `pkgs.fetchzip`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/142204
base-commit: 11952924f1932f7a8a3ed4e4d6dd921b5bf62aef
