From: "sg-qwt" <115715554+sg-qwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] writers.writeBabashka(Bin): set interpreter with no config
Date: Wed, 22 Oct 2025 02:45:33 +0000
Message-ID: <454426.patch.4e7fe358009b@nixpkgs.nixlore.dev>
In-Reply-To: <454426@nixpkgs.nixlore.dev>
References: <454426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454426/commits/4e7fe358009b7b3e84687608edc0f410612ee040
X-GitHub-Login: sg-qwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/writers/scripts.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/writers/scripts.nix b/pkgs/build-support/writers/scripts.nix
index bd4e9209ce67..38e1b4caf8c2 100644
--- a/pkgs/build-support/writers/scripts.nix
+++ b/pkgs/build-support/writers/scripts.nix
@@ -603,7 +603,7 @@ rec {
         "babashka"
       ])
       // {
-        interpreter = "${lib.getExe babashka}";
+        interpreter = "${lib.getExe babashka} --config nil";
       }
     ) name;
 
