From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openapv: enable strictDeps
Date: Sat, 24 Oct 2026 09:33:06 +0000
Message-ID: <578230.patch.16f1b0063792@nixpkgs.nixlore.dev>
In-Reply-To: <578230@nixpkgs.nixlore.dev>
References: <578230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578230/commits/16f1b0063792488d8623342a5f6b4701d39bc00e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openapv/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/op/openapv/package.nix b/pkgs/by-name/op/openapv/package.nix
index b9147f8ba2e6..08ea5a3050f4 100644
--- a/pkgs/by-name/op/openapv/package.nix
+++ b/pkgs/by-name/op/openapv/package.nix
@@ -29,6 +29,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ cmake ];
 
+  strictDeps = true;
+
   doCheck = true;
 
   passthru = {
