From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/18] fishPlugins.autopair: add figsoda to maintainers
Date: Sun, 15 Feb 2026 16:53:40 +0000
Message-ID: <490745.patch.df3158a97d01@nixpkgs.nixlore.dev>
In-Reply-To: <490745@nixpkgs.nixlore.dev>
References: <490745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490745/commits/df3158a97d01eb4c117ef67e548938fe9e78c92c
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 512711cb6462dc2bc180d5d13e5121fd1af527e3)
---
 pkgs/shells/fish/plugins/autopair.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/shells/fish/plugins/autopair.nix b/pkgs/shells/fish/plugins/autopair.nix
index 1340ead71f6c..1bca9e22b4dc 100644
--- a/pkgs/shells/fish/plugins/autopair.nix
+++ b/pkgs/shells/fish/plugins/autopair.nix
@@ -20,6 +20,7 @@ buildFishPlugin rec {
     homepage = "https://github.com/jorgebucaran/autopair.fish";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
+      figsoda
       kidonng
       pyrox0
     ];
