From: "Vladyslav Pekker" <agilesteel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] metals: add agilesteel as maintainer
Date: Fri, 14 Aug 2026 21:07:56 +0000
Message-ID: <552786.patch.ecff117c0b3f@nixpkgs.nixlore.dev>
In-Reply-To: <552786@nixpkgs.nixlore.dev>
References: <552786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552786/commits/ecff117c0b3f9a352948a0710c6893824de995ab
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/me/metals/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/me/metals/package.nix b/pkgs/by-name/me/metals/package.nix
index 109b53fd8e94..05ee878fe6d6 100644
--- a/pkgs/by-name/me/metals/package.nix
+++ b/pkgs/by-name/me/metals/package.nix
@@ -52,6 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Language server for Scala";
     mainProgram = "metals";
     maintainers = with lib.maintainers; [
+      agilesteel
       fabianhjr
       jpaju
       tomahna
