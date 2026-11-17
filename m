From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] airgorah: 0.8.1 -> 0.9.0
Date: Tue, 17 Nov 2026 09:45:29 +0000
Message-ID: <589429.patch.ebfadc356207@nixpkgs.nixlore.dev>
In-Reply-To: <589429@nixpkgs.nixlore.dev>
References: <589429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589429/commits/ebfadc35620738061b9231c3a4065ffa4f75f215
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/martin-olivier/airgorah/compare/refs/tags/v0.8.1...v0.9.0

Changelog: https://github.com/martin-olivier/airgorah/releases/tag/v0.9.0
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
