From: "0xeae3f7c0" <0xeae3f7c0@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pass2csv: fix meta.homepage url
Date: Tue, 12 Aug 2025 18:53:14 +0000
Message-ID: <433168.patch.e769808f8921@nixpkgs.nixlore.dev>
In-Reply-To: <433168@nixpkgs.nixlore.dev>
References: <433168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433168/commits/e769808f892128d5fa96f66fedcaec390175eab5
X-GitHub-Login: 0xeae3f7c0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/pass2csv/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/pass2csv/default.nix b/pkgs/tools/security/pass2csv/default.nix
index 243b92a0a766..854ddf13901d 100644
--- a/pkgs/tools/security/pass2csv/default.nix
+++ b/pkgs/tools/security/pass2csv/default.nix
@@ -30,7 +30,7 @@ buildPythonApplication rec {
   meta = with lib; {
     description = "Export pass(1), \"Standard unix password manager\", to CSV";
     mainProgram = "pass2csv";
-    homepage = "https://github.com/reinefjord/pass2csv";
+    homepage = "https://codeberg.org/svartstare/pass2csv";
     license = licenses.mit;
     maintainers = [ ];
   };
