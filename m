From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fping: split man output
Date: Fri, 30 Jan 2026 13:50:31 +0000
Message-ID: <485333.patch.daf90a747c47@nixpkgs.nixlore.dev>
In-Reply-To: <485333@nixpkgs.nixlore.dev>
References: <485333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485333/commits/daf90a747c47f2e9b321a06497b86f0ed3ff35fc
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fp/fping/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/fp/fping/package.nix b/pkgs/by-name/fp/fping/package.nix
index 4b89421fd401..2fe6932db5aa 100644
--- a/pkgs/by-name/fp/fping/package.nix
+++ b/pkgs/by-name/fp/fping/package.nix
@@ -18,6 +18,11 @@ stdenv.mkDerivation (finalAttrs: {
     "--enable-ipv4"
   ];
 
+  outputs = [
+    "out"
+    "man"
+  ];
+
   meta = {
     description = "Send ICMP echo probes to network hosts";
     homepage = "http://fping.org/";
