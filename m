From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/42] ventoy: update changelog
Date: Tue, 28 Apr 2026 22:01:29 +0000
Message-ID: <514568.patch.25f219447141@nixpkgs.nixlore.dev>
In-Reply-To: <514568@nixpkgs.nixlore.dev>
References: <514568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514568/commits/25f219447141b6a34362db26039d6ff8a83a547c
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/ventoy/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ve/ventoy/package.nix b/pkgs/by-name/ve/ventoy/package.nix
index 902530ecadc5..24f81bb0a8e7 100644
--- a/pkgs/by-name/ve/ventoy/package.nix
+++ b/pkgs/by-name/ve/ventoy/package.nix
@@ -209,7 +209,7 @@ stdenv.mkDerivation (finalAttrs: {
       also browse ISO/WIM/IMG/VHD(x)/EFI files in local disk and boot them.
       800+ image files are tested.  90%+ distros in DistroWatch supported.
     '';
-    changelog = "https://www.ventoy.net/doc_news.html";
+    changelog = "https://www.ventoy.net/en/doc_news.html";
     knownVulnerabilities = [
       ''
         Ventoy uses binary blobs which can't be trusted to be free of malware or compliant to their licenses.
