From: "YanWQ-monad" <YanWQmonad@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smokeping: add LWPProtocolHttps dependency
Date: Mon, 01 Dec 2025 18:50:51 +0000
Message-ID: <466910.patch.3df986e45e21@nixpkgs.nixlore.dev>
In-Reply-To: <466910@nixpkgs.nixlore.dev>
References: <466910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466910/commits/3df986e45e2171fe645d6dc76bb266252fdc262e
X-GitHub-Login: YanWQ-monad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
