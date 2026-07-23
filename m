From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pianoteq: add TODO for Pro variant of Pianoteq
Date: Thu, 23 Jul 2026 21:17:34 +0000
Message-ID: <545036.patch.16c5bc77dd4f@nixpkgs.nixlore.dev>
In-Reply-To: <545036@nixpkgs.nixlore.dev>
References: <545036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545036/commits/16c5bc77dd4fac17239c0963ebf2252323904872
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pianoteq/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pi/pianoteq/package.nix b/pkgs/by-name/pi/pianoteq/package.nix
index 539ec5765df6..fee9f17fc26b 100644
--- a/pkgs/by-name/pi/pianoteq/package.nix
+++ b/pkgs/by-name/pi/pianoteq/package.nix
@@ -344,6 +344,7 @@ let
     trial_9 = mkTrial9 "sha256-1ofPL6F12Gv+k2rZBadOa5Iyukuji6vdww87ufdKjM8=";
     stage_9 = mkStage9 "sha256-Jvm/AhBwgj5INW8U48rJjgDB7j/Z1VnYKczvtrpl/AY=";
     standard_9 = mkStandard9 "sha256-Jvm/AhBwgj5INW8U48rJjgDB7j/Z1VnYKczvtrpl/AY=";
+    #TODO: Add Pianoteq 9 Pro Variant
 
     standard_8 = mkStandard version8 "sha256-ZDGB/SOOz+sWz7P+sNzyaipEH452n8zq5LleO3ztSXc=";
     stage_8 = mkStage version8 "sha256-wuZvyLQ41ZlwlVu5fqGdDW+1GTQWEEXwuCWTSGvmmHY=";
