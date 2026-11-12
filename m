From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inetutils: enable structuredAttrs
Date: Thu, 12 Nov 2026 12:48:26 +0000
Message-ID: <587181.patch.a0ef01e3b581@nixpkgs.nixlore.dev>
In-Reply-To: <587181@nixpkgs.nixlore.dev>
References: <587181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587181/commits/a0ef01e3b581696a0bfeef2347877ace8b9d506e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/inetutils/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/in/inetutils/package.nix b/pkgs/by-name/in/inetutils/package.nix
index b42101a350e1..4a62678deeba 100644
--- a/pkgs/by-name/in/inetutils/package.nix
+++ b/pkgs/by-name/in/inetutils/package.nix
@@ -117,6 +117,8 @@ stdenv.mkDerivation (finalAttrs: {
     EOF
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Collection of common network programs";
 
