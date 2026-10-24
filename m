From: "grizzlywer" <grizzlywer@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] addonforge: enable __structuredAttrs
Date: Sat, 24 Oct 2026 10:41:33 +0000
Message-ID: <578275.patch.33ce69ded8f4@nixpkgs.nixlore.dev>
In-Reply-To: <578275@nixpkgs.nixlore.dev>
References: <578275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578275/commits/33ce69ded8f4b78525f1c3a260feb792519a24c4
X-GitHub-Login: Grizzlywer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/addonforge/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ad/addonforge/package.nix b/pkgs/by-name/ad/addonforge/package.nix
index e95d618de94e..65022f0ca88d 100644
--- a/pkgs/by-name/ad/addonforge/package.nix
+++ b/pkgs/by-name/ad/addonforge/package.nix
@@ -15,6 +15,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "addonforge";
   version = "0.3.0-b17";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "Topher121";
     repo = "AddonForge";
