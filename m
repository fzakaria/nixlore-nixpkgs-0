From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mar1d: fix version; enable strictDeps, structuredAttrs
Date: Sat, 26 Sep 2026 22:11:50 +0000
Message-ID: <567257.patch.ee56030df692@nixpkgs.nixlore.dev>
In-Reply-To: <567257@nixpkgs.nixlore.dev>
References: <567257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567257/commits/ee56030df692f260c0002ce68e820ae0316b0daa
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mar1d/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/mar1d/package.nix b/pkgs/by-name/ma/mar1d/package.nix
index 2b57511e4dd9..cea9ed777ed9 100644
--- a/pkgs/by-name/ma/mar1d/package.nix
+++ b/pkgs/by-name/ma/mar1d/package.nix
@@ -14,7 +14,10 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "MAR1D";
-  version = "unstable-2023-02-02";
+  version = "0.3.1-unstable-2023-02-02";
+
+  strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     hash = "sha256-kZERhwnTpBhjx6MLdf1bYCWMjtTiId/5a69kRt+/6oY=";
