From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] olivetin: add known vulnerabilities
Date: Sun, 15 Mar 2026 17:04:40 +0000
Message-ID: <500139.patch.c689d1bceea6@nixpkgs.nixlore.dev>
In-Reply-To: <500139@nixpkgs.nixlore.dev>
References: <500139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500139/commits/c689d1bceea6dfe5189fdb856359fc66861be9d8
X-GitHub-Login: delliottxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cb203e669def3e03d0006237ff21556e408277f9)
---
 pkgs/by-name/ol/olivetin/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/ol/olivetin/package.nix b/pkgs/by-name/ol/olivetin/package.nix
index 764b66fd36fa..6adec86ce479 100644
--- a/pkgs/by-name/ol/olivetin/package.nix
+++ b/pkgs/by-name/ol/olivetin/package.nix
@@ -142,6 +142,16 @@ buildGoModule (
       license = lib.licenses.agpl3Only;
       maintainers = with lib.maintainers; [ defelo ];
       mainProgram = "OliveTin";
+      knownVulnerabilities = [
+        "CVE-2026-27626: OS Command Injection via password argument type and webhook JSON extraction bypasses shell safety checks"
+        "CVE-2026-28342: Unauthenticated Denial of Service via Memory Exhaustion in PasswordHash API Endpoint"
+        "CVE-2026-30223: JWT Audience Validation Bypass in Local Key and HMAC Modes"
+        "CVE-2026-28789: Unauthenticated DoS via concurrent map writes in OAuth2 state handling"
+        "CVE-2026-30224: Session Fixation - Logout Fails to Invalidate Server-Side Session"
+        "CVE-2026-28790: Unauthenticated Action Termination via KillAction When Guests Must Login"
+        "CVE-2026-30233: View permission not being checked when returning dashboards"
+        "CVE-2026-30225: RestartAction always runs actions as guest"
+      ];
     };
   }
 )
