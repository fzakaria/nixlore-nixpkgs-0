From: "Jack Kelly" <jack@jackkelly.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jbigkit: Pin commit hashes from Arch Linux gitlab
Date: Tue, 01 Dec 2026 04:10:54 +0000
Message-ID: <595935.patch.9c8abffe4b2a@nixpkgs.nixlore.dev>
In-Reply-To: <595935@nixpkgs.nixlore.dev>
References: <595935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595935/commits/9c8abffe4b2ad6ea0daf1847239fa1382132b067
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patches are not present on upstream's `main`.

(cherry picked from commit 7eecb5058d238777af76d2cefe7f46e53355f773)
---
 pkgs/by-name/jb/jbigkit/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/jb/jbigkit/package.nix b/pkgs/by-name/jb/jbigkit/package.nix
index 46b66f21f6b2..e3180f7b7184 100644
--- a/pkgs/by-name/jb/jbigkit/package.nix
+++ b/pkgs/by-name/jb/jbigkit/package.nix
@@ -17,33 +17,33 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     # Archlinux patch: this helps users to reduce denial-of-service risks, as in CVE-2017-9937
     (fetchpatch {
-      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/jbigkit/-/raw/main/0013-new-jbig.c-limit-s-maxmem-maximum-decoded-image-size.patch";
+      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/jbigkit/-/raw/227cd22f5001dfcfadd079dab7791d1b29ec5e7c/0013-new-jbig.c-limit-s-maxmem-maximum-decoded-image-size.patch";
       hash = "sha256-Yq5qCTF7KZTrm4oeWbpctb+QLt3shJUGEReZvd0ey9k=";
     })
     # Archlinux patch: fix heap overflow
     (fetchpatch {
-      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/jbigkit/-/raw/main/0015-jbg_newlen-check-for-end-of-file-within-MARKER_NEWLE.patch";
+      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/jbigkit/-/raw/227cd22f5001dfcfadd079dab7791d1b29ec5e7c/0015-jbg_newlen-check-for-end-of-file-within-MARKER_NEWLE.patch";
       hash = "sha256-F3qA/btR9D9NfzrNY76X4Z6vG6NrisI36SjCDjS+F5s=";
     })
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     # Archlinux patch: build shared object
     (fetchpatch {
-      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/jbigkit/-/raw/main/jbigkit-2.1-shared_lib.patch";
+      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/jbigkit/-/raw/227cd22f5001dfcfadd079dab7791d1b29ec5e7c/jbigkit-2.1-shared_lib.patch";
       hash = "sha256-+efeeKg3FJ/TjSOj58kD+DwnaCm3zhGzKLfUes/d5rg=";
     })
     (fetchpatch {
-      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/jbigkit/-/raw/main/jbigkit-2.1-ldflags.patch";
+      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/jbigkit/-/raw/227cd22f5001dfcfadd079dab7791d1b29ec5e7c/jbigkit-2.1-ldflags.patch";
       hash = "sha256-ik3NifyuhDHnIMTrNLAKInPgu2F5u6Gvk9daqrn8ZhY=";
     })
     # Archlinux patch: update coverity
     (fetchpatch {
-      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/jbigkit/-/raw/main/jbigkit-2.1-coverity.patch";
+      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/jbigkit/-/raw/227cd22f5001dfcfadd079dab7791d1b29ec5e7c/jbigkit-2.1-coverity.patch";
       hash = "sha256-APm9A2f4sMufuY3cnL9HOcSCa9ov3pyzgQTTKLd49/E=";
     })
     # Archlinux patch: fix build warnings
     (fetchpatch {
-      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/jbigkit/-/raw/main/jbigkit-2.1-build_warnings.patch";
+      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/jbigkit/-/raw/227cd22f5001dfcfadd079dab7791d1b29ec5e7c/jbigkit-2.1-build_warnings.patch";
       hash = "sha256-lDEJ1bvZ+zR7K4CiTq+aXJ8PGjILE3W13kznLLlGOOg=";
     })
   ];
