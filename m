From: "YanWQ-monad" <YanWQmonad@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] smokeping: add LWPProtocolHttps dependency
Date: Fri, 12 Dec 2025 22:23:14 +0000
Message-ID: <470269.patch.b571ec834d5d@nixpkgs.nixlore.dev>
In-Reply-To: <470269@nixpkgs.nixlore.dev>
References: <470269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470269/commits/b571ec834d5d5859219edd3c2aada0904eb809de
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3df986e45e2171fe645d6dc76bb266252fdc262e)
---
 pkgs/by-name/sm/smokeping/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sm/smokeping/package.nix b/pkgs/by-name/sm/smokeping/package.nix
index cc17ecae7ac6..d5156d3f696b 100644
--- a/pkgs/by-name/sm/smokeping/package.nix
+++ b/pkgs/by-name/sm/smokeping/package.nix
@@ -40,6 +40,7 @@ stdenv.mkDerivation rec {
     NetOpenSSH
     NetSNMP
     LWP
+    LWPProtocolHttps
     IOTty
     fping
     NetDNS
