From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] olivetin: sort `knownVulnerabilities`
Date: Sun, 15 Mar 2026 17:05:16 +0000
Message-ID: <500139.patch.0f44fdb57fdb@nixpkgs.nixlore.dev>
In-Reply-To: <500139@nixpkgs.nixlore.dev>
References: <500139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500139/commits/0f44fdb57fdb20a06cf4b978141870ea9b981898
X-GitHub-Login: delliottxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d22ebf086f1b59784796d2d8ab08786b6bee9b1f)
---
 pkgs/by-name/ol/olivetin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ol/olivetin/package.nix b/pkgs/by-name/ol/olivetin/package.nix
index 6adec86ce479..6da706e5c1a9 100644
--- a/pkgs/by-name/ol/olivetin/package.nix
+++ b/pkgs/by-name/ol/olivetin/package.nix
@@ -145,12 +145,12 @@ buildGoModule (
       knownVulnerabilities = [
         "CVE-2026-27626: OS Command Injection via password argument type and webhook JSON extraction bypasses shell safety checks"
         "CVE-2026-28342: Unauthenticated Denial of Service via Memory Exhaustion in PasswordHash API Endpoint"
-        "CVE-2026-30223: JWT Audience Validation Bypass in Local Key and HMAC Modes"
         "CVE-2026-28789: Unauthenticated DoS via concurrent map writes in OAuth2 state handling"
-        "CVE-2026-30224: Session Fixation - Logout Fails to Invalidate Server-Side Session"
         "CVE-2026-28790: Unauthenticated Action Termination via KillAction When Guests Must Login"
-        "CVE-2026-30233: View permission not being checked when returning dashboards"
+        "CVE-2026-30223: JWT Audience Validation Bypass in Local Key and HMAC Modes"
+        "CVE-2026-30224: Session Fixation - Logout Fails to Invalidate Server-Side Session"
         "CVE-2026-30225: RestartAction always runs actions as guest"
+        "CVE-2026-30233: View permission not being checked when returning dashboards"
       ];
     };
   }
