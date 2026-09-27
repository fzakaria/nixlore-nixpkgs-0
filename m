From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] airgorah: 0.8.1 -> 0.9.0
Date: Sun, 27 Sep 2026 00:37:03 +0000
Message-ID: <567298.patch.3ca62afedd83@nixpkgs.nixlore.dev>
In-Reply-To: <567298@nixpkgs.nixlore.dev>
References: <567298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567298/commits/3ca62afedd83a58c1424b47226f93c29c2bd25b4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ai/airgorah/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ai/airgorah/package.nix b/pkgs/by-name/ai/airgorah/package.nix
index c47180aef6be..c7d7224b391f 100644
--- a/pkgs/by-name/ai/airgorah/package.nix
+++ b/pkgs/by-name/ai/airgorah/package.nix
@@ -19,16 +19,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "airgorah";
-  version = "0.8.1";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = "martin-olivier";
     repo = "airgorah";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gRQ596NhvOmsGscYsl4o+bhPbanx5kFOJnEeXPTVJEY=";
+    hash = "sha256-qsDSdylyRNGWvru59eB9u7ZLCA3m++vtYGpDOcWUz/s=";
   };
 
-  cargoHash = "sha256-y9akyXjNHaqSJIvFOiYbg+AygSV9KTWJ2pBlgGaJFOs=";
+  cargoHash = "sha256-T+VbYhpl81jgGjyoOKO2U/nq/s+hJ6DnGQeFGZpV5wo=";
 
   nativeBuildInputs = [
     pkg-config
