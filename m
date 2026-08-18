From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "prs: 0.5.6 -> 0.5.7"
Date: Tue, 18 Aug 2026 23:26:17 +0000
Message-ID: <554110.patch.16663ed0d609@nixpkgs.nixlore.dev>
In-Reply-To: <554110@nixpkgs.nixlore.dev>
References: <554110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554110/commits/16663ed0d609a3bbe490c18c72f562464332abf0
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prs/package.nix b/pkgs/by-name/pr/prs/package.nix
index 81f815f02791..28824bd381e2 100644
--- a/pkgs/by-name/pr/prs/package.nix
+++ b/pkgs/by-name/pr/prs/package.nix
@@ -16,16 +16,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "prs";
-  version = "0.5.7";
+  version = "0.5.6";
 
   src = fetchFromGitLab {
     owner = "timvisee";
     repo = "prs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-U0qaFrRp2KTKejPivd62tWM7qsGiBmGsWrEpTnCroyY=";
+    hash = "sha256-oV5i93+4+ZI1ngZX6A68vXQ3NtjChK8AzgjZC3URmBw=";
   };
 
-  cargoHash = "sha256-xPF3HeDU6AXQ0M4utko3SCuLVBjj/qMjTCeSUT6kGmo=";
+  cargoHash = "sha256-430/6Ww+PUBwyDs5vWLsMyHDEfF9wxgYZd455G5sj/w=";
 
   nativeBuildInputs = [
     gpgme
