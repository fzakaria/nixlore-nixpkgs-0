From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] inxi: split man output
Date: Sun, 08 Feb 2026 15:33:07 +0000
Message-ID: <488373.patch.822e068f0f24@nixpkgs.nixlore.dev>
In-Reply-To: <488373@nixpkgs.nixlore.dev>
References: <488373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488373/commits/822e068f0f24c6fcbf5bdaf2988e3aabdc608df6
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/inxi/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/in/inxi/package.nix b/pkgs/by-name/in/inxi/package.nix
index 760e76837010..94c2680b1c79 100644
--- a/pkgs/by-name/in/inxi/package.nix
+++ b/pkgs/by-name/in/inxi/package.nix
@@ -87,6 +87,11 @@ stdenv.mkDerivation (finalAttrs: {
     installManPage inxi.1
   '';
 
+  outputs = [
+    "out"
+    "man"
+  ];
+
   meta = {
     description = "Full featured CLI system information tool";
     longDescription = ''
