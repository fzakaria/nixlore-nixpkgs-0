From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reknife: 1.8.2 -> 1.8.3
Date: Mon, 12 Oct 2026 09:36:01 +0000
Message-ID: <573129.patch.f30299086dac@nixpkgs.nixlore.dev>
In-Reply-To: <573129@nixpkgs.nixlore.dev>
References: <573129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573129/commits/f30299086dacb0f76ece6880a699dd94505ae158
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/reknife/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/reknife/package.nix b/pkgs/by-name/re/reknife/package.nix
index 6df8b9c22902..07c65d0a3ca7 100644
--- a/pkgs/by-name/re/reknife/package.nix
+++ b/pkgs/by-name/re/reknife/package.nix
@@ -8,17 +8,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "reknife";
-  version = "1.8.2";
+  version = "1.8.3";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "bl4ckr0ss3";
     repo = "knife";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-uHYSNKe8CsOBJUO55dNzFJ986h3SdYN/a7K9XOnzfcY=";
+    hash = "sha256-ZGQJHjMwQHd1Hr9herM8+zM2BFflrZVz/rZFMB55cME=";
   };
 
-  cargoHash = "sha256-NbIv7WtWvyeZ0ZwFGPvS57AgBE+7z0mdFu4+NK/+lQE=";
+  cargoHash = "sha256-36KJ51mOp7otWN9BcvCb8+XQhbfFL6MrpiRL9JDl3/w=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
 
