From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] {nixos,}/doc/rl: hijack release note to promote pro-channel agenda
Date: Sun, 25 Oct 2026 09:24:10 +0000
Message-ID: <578709.patch.7ee8363d0cb3@nixpkgs.nixlore.dev>
In-Reply-To: <578709@nixpkgs.nixlore.dev>
References: <578709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578709/commits/7ee8363d0cb3500d586297ddf7a7725f4c42969b
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2611.section.md              | 3 +++
 nixos/doc/manual/release-notes/rl-2611.section.md | 3 +++
 2 files changed, 6 insertions(+)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 92b7100ada73..30808d1e77a9 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -16,6 +16,9 @@
   +nixpkgs.url = "https://channels.nixos.org/nixos-26.05/nixexprs.tar.zst";
   ```
 
+  (Note: It is recommended to use these channel tarballs instead of `github:NixOS/nixpkgs` inputs in cases where
+  specific revisions do not need to be pinned. Benefits include smaller download sizes and IPv6 support.)
+
 - GCC has been updated from GCC 15 to GCC 16. This introduces some backwards-incompatible changes. Refer to the [upstream porting guide](https://gcc.gnu.org/gcc-16/porting_to.html) for details.
 
 - Emacs has been updated to 31.
diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 3c14c6745a47..f125cd3e24b8 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -18,6 +18,9 @@
   +nixpkgs.url = "https://channels.nixos.org/nixos-26.05/nixexprs.tar.zst";
   ```
 
+  (Note: It is recommended to use these channel tarballs instead of `github:NixOS/nixpkgs` inputs in cases where
+  specific revisions do not need to be pinned. Benefits include smaller download sizes and IPv6 support.)
+
 - Nix was updated to 2.35, which brings a lot of improvements and fixes. See the release notes for
   [2.35](https://nix.dev/manual/nix/latest/release-notes/rl-2.35).
 
