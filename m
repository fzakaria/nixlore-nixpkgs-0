From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] roxctl: enable structuredAttrs
Date: Sat, 05 Dec 2026 21:09:56 +0000
Message-ID: <598103.patch.83bdb48ced34@nixpkgs.nixlore.dev>
In-Reply-To: <598103@nixpkgs.nixlore.dev>
References: <598103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598103/commits/83bdb48ced34acf36e86ae382c40f8b589e011ba
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/roxctl/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ro/roxctl/package.nix b/pkgs/by-name/ro/roxctl/package.nix
index 4ec416252286..d822f094897b 100644
--- a/pkgs/by-name/ro/roxctl/package.nix
+++ b/pkgs/by-name/ro/roxctl/package.nix
@@ -43,6 +43,8 @@ buildGoModule (finalAttrs: {
     command = "roxctl version";
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Command-line client of the StackRox Kubernetes Security Platform";
     mainProgram = "roxctl";
