From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] openproject: init at 17.9.1
Date: Wed, 18 Feb 2026 08:36:20 +0000
Message-ID: <491672.patch.9e4b214d6bbc@nixpkgs.nixlore.dev>
In-Reply-To: <491672@nixpkgs.nixlore.dev>
References: <491672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491672/commits/9e4b214d6bbc0a6e30d00741878dbcc02f1c9314
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0001-build-source-gem-only.patch          |  269 +
 pkgs/by-name/op/openproject/Gemfile.lock      | 2324 ++++++
 pkgs/by-name/op/openproject/gemset.nix        | 6749 +++++++++++++++++
 pkgs/by-name/op/openproject/package.nix       |  120 +
 pkgs/by-name/op/openproject/update.sh         |   23 +
 5 files changed, 9485 insertions(+)
 create mode 100644 pkgs/by-name/op/openproject/0001-build-source-gem-only.patch
 create mode 100644 pkgs/by-name/op/openproject/Gemfile.lock
 create mode 100644 pkgs/by-name/op/openproject/gemset.nix
 create mode 100644 pkgs/by-name/op/openproject/package.nix
 create mode 100755 pkgs/by-name/op/openproject/update.sh

[nixlore: this patch is 282072 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/op/openproject/0001-build-source-gem-only.patch b/pkgs/by-name/op/openproject/0001-build-source-gem-only.patch
diff --git a/pkgs/by-name/op/openproject/Gemfile.lock b/pkgs/by-name/op/openproject/Gemfile.lock
diff --git a/pkgs/by-name/op/openproject/gemset.nix b/pkgs/by-name/op/openproject/gemset.nix
diff --git a/pkgs/by-name/op/openproject/package.nix b/pkgs/by-name/op/openproject/package.nix
diff --git a/pkgs/by-name/op/openproject/update.sh b/pkgs/by-name/op/openproject/update.sh

The whole patch: https://github.com/NixOS/nixpkgs/commit/9e4b214d6bbc0a6e30d00741878dbcc02f1c9314.patch
