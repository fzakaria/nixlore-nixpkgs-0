From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chezmoi: 2.74.0 -> 2.74.1
Date: Wed, 11 Nov 2026 07:44:43 +0000
Message-ID: <586596.patch.88c6b38aee71@nixpkgs.nixlore.dev>
In-Reply-To: <586596@nixpkgs.nixlore.dev>
References: <586596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586596/commits/88c6b38aee7160f99b065d37fb5f63e7d64b9657
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chezmoi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/chezmoi/package.nix b/pkgs/by-name/ch/chezmoi/package.nix
index 6834bb62b63e..504ddfe3e072 100644
--- a/pkgs/by-name/ch/chezmoi/package.nix
+++ b/pkgs/by-name/ch/chezmoi/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "chezmoi";
-  version = "2.74.0";
+  version = "2.74.1";
 
   src = fetchFromGitHub {
     owner = "twpayne";
     repo = "chezmoi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-eGhM+N0TKb9vg8j39rry+Trbssn4r/BJLipwYoTfzIc=";
+    hash = "sha256-4ZsL9ulKzX2wc15dI0AEfuU0DxLVfTM5gC2qJbUBQl4=";
   };
 
-  vendorHash = "sha256-ISXhn12APVR54t73ROZzUVoN8JmHJ2cnRJwaHiSdHvg=";
+  vendorHash = "sha256-K1WeEUe2FHlsVCs2rOsdiFLxtBCrdPxVwKeT7AX8TOQ=";
 
   nativeBuildInputs = [
     installShellFiles
