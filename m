From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/26] rPackages.openfhe_R: fix build
Date: Tue, 20 Oct 2026 12:02:58 +0000
Message-ID: <576371.patch.89b76e704f26@nixpkgs.nixlore.dev>
In-Reply-To: <576371@nixpkgs.nixlore.dev>
References: <576371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576371/commits/89b76e704f26da636cfcaa2b5b3aa46caa183088
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index ebf84fd1c1a3..7a23f7e7c917 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -897,6 +897,10 @@ let
     ];
     odbc = [ pkgs.pkg-config ];
     opencv = [ pkgs.pkg-config ];
+    openfhe_R = with pkgs; [
+      cmake
+      which
+    ];
     openssl = [ pkgs.pkg-config ];
     orbweaver = with pkgs; [
       cargo
