From: "Oliver Schmidt" <os@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] doc/release-notes: note breaking changes in vinyl-cache
Date: Mon, 09 Nov 2026 16:54:58 +0000
Message-ID: <585578.patch.79924c3b6a74@nixpkgs.nixlore.dev>
In-Reply-To: <585578@nixpkgs.nixlore.dev>
References: <585578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585578/commits/79924c3b6a746d7b7549ae3b7eb93c8be1801a42
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2611.section.md | 2 ++
 pkgs/servers/vinyl-cache/default.nix | 2 +-
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 125dfd690f99..5440469e5cc3 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -165,6 +165,8 @@
 
 - `forgejo` has been updated to major version 17, which includes breaking changes. See the [upstream release notes](https://forgejo.org/2026-10-release-v17-0/#breaking-changes) for more details.
 
+- `vinyl-cache` has been updated from 9.0.x to 9.1.x. See the project's [update instructions](https://vinyl-cache.org/docs/9.1/whats-new/upgrading-9.1.html) for the few breaking changes it entails.
+
 - `python3Packages.django-health-check` has been updated to major version 4. See its [migration guide](https://codingjoe.dev/django-health-check/migrate-to-v4/) and [changelog](https://github.com/codingjoe/django-health-check/releases/tag/4.0.0) for breaking changes.
 
 - `jmtpfs` has been removed due to lack of maintenance and fuse3 support.
diff --git a/pkgs/servers/vinyl-cache/default.nix b/pkgs/servers/vinyl-cache/default.nix
index e61f26b724a5..f0d17166e944 100644
--- a/pkgs/servers/vinyl-cache/default.nix
+++ b/pkgs/servers/vinyl-cache/default.nix
@@ -145,7 +145,7 @@ let
     });
 in
 {
-  # EOL 2027-03-16
+  # EOL date not announced yet
   vinyl-cache_9 = generic {
     version = "9.1.0";
     hash = "sha256-OECgbdDNIS/R477riwhtvXw1yjHP4ZYv4lhjY6Y0EKo=";
