From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] seqkit: 2.10.0 -> 2.10.1
Date: Tue, 19 Aug 2025 12:53:02 +0000
Message-ID: <434981.patch.c8205350b03b@nixpkgs.nixlore.dev>
In-Reply-To: <434981@nixpkgs.nixlore.dev>
References: <434981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434981/commits/c8205350b03b64b90adcd4b39c48c2b067bb546c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seqkit/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/se/seqkit/package.nix b/pkgs/by-name/se/seqkit/package.nix
index faeb50394a31..1ae14c39ff43 100644
--- a/pkgs/by-name/se/seqkit/package.nix
+++ b/pkgs/by-name/se/seqkit/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule rec {
   pname = "seqkit";
-  version = "2.10.0";
+  version = "2.10.1";
 
   src = fetchFromGitHub {
     owner = "shenwei356";
     repo = "seqkit";
     rev = "v${version}";
-    sha256 = "sha256-W272ymy56aHRSOmi/0nCaU+AeaC0U/RyxzHOKR9meo4=";
+    sha256 = "sha256-rWmz9dPGCLY2d7aifRrz/GDiFTcc49+eB1xJLxs+Fyc=";
   };
 
-  vendorHash = "sha256-mmefX3SpQoSdpuwoxFmlYocE9ETOHz3fh/IDG5LlY7E=";
+  vendorHash = "sha256-v8aAY6MQS8jsyd7eVm5liAG5ChPELNKu4b8U/3y6bL4=";
 
   meta = with lib; {
     description = "Cross-platform and ultrafast toolkit for FASTA/Q file manipulation";
