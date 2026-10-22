From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] horcrux: enable strictDeps, structuredAttrs
Date: Thu, 22 Oct 2026 19:31:27 +0000
Message-ID: <577505.patch.18cbe22b376a@nixpkgs.nixlore.dev>
In-Reply-To: <577505@nixpkgs.nixlore.dev>
References: <577505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577505/commits/18cbe22b376a599f56635b0a80cf70a7f9fc1042
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/horcrux/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ho/horcrux/package.nix b/pkgs/by-name/ho/horcrux/package.nix
index ead77861f447..c8ffea6ca170 100644
--- a/pkgs/by-name/ho/horcrux/package.nix
+++ b/pkgs/by-name/ho/horcrux/package.nix
@@ -8,6 +8,9 @@ buildGoModule {
   pname = "horcrux";
   version = "0.3-unstable-2023-09-19";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "jesseduffield";
     repo = "horcrux";
