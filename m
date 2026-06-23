From: "Alex Spaulding" <aspauldingcode@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] plugin-playground: init at 1.0-pre
Date: Tue, 23 Jun 2026 03:35:15 +0000
Message-ID: <534452.patch.64f046b02db0@nixpkgs.nixlore.dev>
In-Reply-To: <534452@nixpkgs.nixlore.dev>
References: <534452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534452/commits/64f046b02db03164d511a6ce16af04590edf112f
X-GitHub-Login: aspauldingcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply suggestion from @RossSmyth
add package description to package meta data.

Apply suggestion from @RossSmyth
tag slint-ui into the derivation with the version number

Apply suggestion from @RossSmyth

Co-authored-by: Ross Smyth <18294397+RossSmyth@users.noreply.github.com>
---
 pkgs/by-name/pl/plugin-playground/Cargo.lock  | 14147 ++++++++++++++++
 pkgs/by-name/pl/plugin-playground/package.nix |    87 +
 2 files changed, 14234 insertions(+)
 create mode 100644 pkgs/by-name/pl/plugin-playground/Cargo.lock
 create mode 100644 pkgs/by-name/pl/plugin-playground/package.nix

[nixlore: this patch is 354425 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/pl/plugin-playground/Cargo.lock b/pkgs/by-name/pl/plugin-playground/Cargo.lock
diff --git a/pkgs/by-name/pl/plugin-playground/package.nix b/pkgs/by-name/pl/plugin-playground/package.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/64f046b02db03164d511a6ce16af04590edf112f.patch
