From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/15] fishPlugins.autopair: add figsoda to maintainers
Date: Tue, 10 Feb 2026 21:37:19 +0000
Message-ID: <489217.patch.512711cb6462@nixpkgs.nixlore.dev>
In-Reply-To: <489217@nixpkgs.nixlore.dev>
References: <489217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489217/commits/512711cb6462dc2bc180d5d13e5121fd1af527e3
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/fish/plugins/autopair.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/shells/fish/plugins/autopair.nix b/pkgs/shells/fish/plugins/autopair.nix
index a68f54d284be..0c53dcc120a2 100644
--- a/pkgs/shells/fish/plugins/autopair.nix
+++ b/pkgs/shells/fish/plugins/autopair.nix
@@ -20,6 +20,7 @@ buildFishPlugin rec {
     homepage = "https://github.com/jorgebucaran/autopair.fish";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
+      figsoda
       kidonng
     ];
   };
