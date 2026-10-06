From: "Friedrich Altheide" <friedrich.altheide@w34you.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] virtualboxKvm: Bump to 7.2.0 patchset
Date: Tue, 06 Oct 2026 11:04:46 +0000
Message-ID: <570842.patch.e3842bd63366@nixpkgs.nixlore.dev>
In-Reply-To: <570842@nixpkgs.nixlore.dev>
References: <570842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570842/commits/e3842bd63366ed0da051d9524bc2f9e57967a87d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 50c1547a5c872b8d67aeafb6ff95c1afabedbee5)
---
 pkgs/applications/virtualization/virtualbox/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
index f65a5c21c0b7..fd45b06c1ef2 100644
--- a/pkgs/applications/virtualization/virtualbox/default.nix
+++ b/pkgs/applications/virtualization/virtualbox/default.nix
@@ -76,9 +76,9 @@ let
   virtualboxSubVersion = "";
   virtualboxSha256 = "5c2138213b72f36c129b92c2c267f2a40e9c98513f4c86a584327f09f9be706d";
 
-  kvmPatchVboxVersion = "7.2.6";
-  kvmPatchVersion = "20260201";
-  kvmPatchHash = "sha256-pq4DPLwHRRAMJjmfXympDxJK9+d+LwTOxBqxAm0pl3o=";
+  kvmPatchVboxVersion = "7.2.20";
+  kvmPatchVersion = "20260930";
+  kvmPatchHash = "sha256-gqfAsW2AQFXC0MAss0NfucKYAbpxvT9eYdStYAunwbk=";
 
   # The KVM build is not compatible to VirtualBox's kernel modules. So don't export
   # modsrc at all.
