From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nixos/openthread-border-router: use Type=notify
Date: Wed, 21 Oct 2026 14:30:05 +0000
Message-ID: <576866.patch.fc32c805d168@nixpkgs.nixlore.dev>
In-Reply-To: <576866@nixpkgs.nixlore.dev>
References: <576866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576866/commits/fc32c805d16808419d60e39b0d673d83ae6128e9
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/home-automation/openthread-border-router.nix        | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/home-automation/openthread-border-router.nix b/nixos/modules/services/home-automation/openthread-border-router.nix
index 4d0c84e5b204..8f94eb828908 100644
--- a/nixos/modules/services/home-automation/openthread-border-router.nix
+++ b/nixos/modules/services/home-automation/openthread-border-router.nix
@@ -214,6 +214,7 @@ in
           THREAD_IF = cfg.interfaceName;
         };
         serviceConfig = {
+          Type = "notify";
           Group = "otbr";
           ExecStart = lib.concatStringsSep " " (
             lib.concatLists [
