From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] {openobserve,openobserve-ee}: add EpicEric as a maintainer
Date: Wed, 16 Sep 2026 17:43:18 +0000
Message-ID: <563976.patch.09b654cca0d0@nixpkgs.nixlore.dev>
In-Reply-To: <563976@nixpkgs.nixlore.dev>
References: <563976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563976/commits/09b654cca0d06f24936175f7a416ba75f504cd1c
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openobserve/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/op/openobserve/package.nix b/pkgs/by-name/op/openobserve/package.nix
index 7fc9117fe872..6079b416f7cc 100644
--- a/pkgs/by-name/op/openobserve/package.nix
+++ b/pkgs/by-name/op/openobserve/package.nix
@@ -30,6 +30,7 @@ let
     description = "Cloud-native observability platform built specifically for logs, metrics, traces, analytics & realtime user-monitoring";
     mainProgram = "openobserve";
     maintainers = with lib.maintainers; [
+      EpicEric
       happysalada
       kashw2
     ];
