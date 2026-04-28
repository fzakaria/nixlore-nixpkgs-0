From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] cups: enable `strictDeps`
Date: Tue, 28 Apr 2026 10:25:15 +0000
Message-ID: <514379.patch.996cb7716a29@nixpkgs.nixlore.dev>
In-Reply-To: <514379@nixpkgs.nixlore.dev>
References: <514379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514379/commits/996cb7716a290b80edcf93b0a390a3414ca98b02
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cups/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/cu/cups/package.nix b/pkgs/by-name/cu/cups/package.nix
index 73330325f966..e57e7f5329f6 100644
--- a/pkgs/by-name/cu/cups/package.nix
+++ b/pkgs/by-name/cu/cups/package.nix
@@ -33,6 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   __structuredAttrs = true;
+  strictDeps = true;
 
   outputs = [
     "out"
