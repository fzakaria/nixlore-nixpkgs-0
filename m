From: "ZHAO Jin-Xiang" <xiaoxiangmoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] antigravity: remove darwin fixup
Date: Wed, 19 Nov 2025 02:59:22 +0000
Message-ID: <463071.patch.dcf7e1efe7a7@nixpkgs.nixlore.dev>
In-Reply-To: <463071@nixpkgs.nixlore.dev>
References: <463071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463071/commits/dcf7e1efe7a736bc370b2d65a941cc7157f56fd0
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/antigravity/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/an/antigravity/package.nix b/pkgs/by-name/an/antigravity/package.nix
index 3573c0fc418f..c7cc959d1696 100644
--- a/pkgs/by-name/an/antigravity/package.nix
+++ b/pkgs/by-name/an/antigravity/package.nix
@@ -43,6 +43,8 @@ callPackage vscode-generic {
   tests = { };
   updateScript = ./update.sh;
 
+  dontFixup = hostPlatform.isDarwin;
+
   meta = {
     mainProgram = "antigravity";
     description = "Agentic development platform, evolving the IDE into the agent-first era";
