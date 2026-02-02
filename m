From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/polaris: set `Type=notify`
Date: Mon, 02 Feb 2026 02:51:56 +0000
Message-ID: <486135.patch.d76c94ca3ca2@nixpkgs.nixlore.dev>
In-Reply-To: <486135@nixpkgs.nixlore.dev>
References: <486135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486135/commits/d76c94ca3ca27544324f2737c0199cbc4a472a23
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/polaris.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/misc/polaris.nix b/nixos/modules/services/misc/polaris.nix
index c6aebe1cc66c..e326e33b6549 100644
--- a/nixos/modules/services/misc/polaris.nix
+++ b/nixos/modules/services/misc/polaris.nix
@@ -87,6 +87,7 @@ in
       wantedBy = [ "multi-user.target" ];
 
       serviceConfig = rec {
+        Type = "notify";
         User = cfg.user;
         Group = cfg.group;
         DynamicUser = true;
