From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] hexyl: to structuredAttrs
Date: Sat, 15 Aug 2026 20:22:28 +0000
Message-ID: <553097.patch.09180f9e8148@nixpkgs.nixlore.dev>
In-Reply-To: <553097@nixpkgs.nixlore.dev>
References: <553097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553097/commits/09180f9e81488d6c3cdb8e0630115d6ea406725d
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/hexyl/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/he/hexyl/package.nix b/pkgs/by-name/he/hexyl/package.nix
index f4b39771d8bf..d45c65c60de5 100644
--- a/pkgs/by-name/he/hexyl/package.nix
+++ b/pkgs/by-name/he/hexyl/package.nix
@@ -22,6 +22,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-/+0oRyA9gfucfBTdkN9Q5eUZOWNDIAOj634yAc7Hzn0=";
 
+  __structuredAttrs = true;
+
   nativeInstallCheckInputs = [
     versionCheckHook
     installShellFiles
