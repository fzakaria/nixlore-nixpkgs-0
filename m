From: "Adriaan de Groot" <groot@kde.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] Changes: post-release housekeeping
Date: Sun, 03 Aug 2025 13:22:02 +0000
Message-ID: <430636.patch.b2a3afbef088@nixpkgs.nixlore.dev>
In-Reply-To: <430636@nixpkgs.nixlore.dev>
References: <430636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430636/commits/b2a3afbef088d38ae4b0284f936695d09770b5dd
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/calamares-nixos-extensions/src/CHANGES      | 6 ++++++
 .../by-name/ca/calamares-nixos-extensions/src/ci/RELEASE.sh | 1 +
 2 files changed, 7 insertions(+)

diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/CHANGES b/pkgs/by-name/ca/calamares-nixos-extensions/src/CHANGES
index 0772b0b6ead5..a6725eab3055 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/CHANGES
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/CHANGES
@@ -7,6 +7,12 @@ changes and contributors are listed. Note that Calamares-Extensions does not
 have a historical changelog -- this log starts with version 1.0.0.
 
 
+# 1.x.x (unreleased) #
+
+This release contains contributions from (alphabetically by first name):
+ - No external contributors yet
+
+
 # 1.1.0 (2021-01-04) #
 
 This release contains contributions from (alphabetically by first name):
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/ci/RELEASE.sh b/pkgs/by-name/ca/calamares-nixos-extensions/src/ci/RELEASE.sh
index c4a38c3dffe9..dd95e45deba6 100755
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/ci/RELEASE.sh
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/ci/RELEASE.sh
@@ -31,6 +31,7 @@
 #   * `-B` do not build (before tagging)
 #   * `-P` do not package (tag, sign, tarball)
 #   * `-T` do not respect string freeze
+#   * `-C <args>` set extra arguments to pass to CMake
 #
 # The build / package settings can be influenced via environment variables:
 #   * BUILD_DEFAULT set to `false` to avoid first build with gcc
