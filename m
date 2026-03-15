From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] olivetin: add CVE-2026-31817 to `knownVulnerabilities`
Date: Sun, 15 Mar 2026 17:05:17 +0000
Message-ID: <500139.patch.99ef144cd7e9@nixpkgs.nixlore.dev>
In-Reply-To: <500139@nixpkgs.nixlore.dev>
References: <500139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500139/commits/99ef144cd7e97c59382fed4e7abc35e98af661a3
X-GitHub-Login: delliottxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0cca63b7dafa7f783685d575947bda3c09701926)
---
 pkgs/by-name/ol/olivetin/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ol/olivetin/package.nix b/pkgs/by-name/ol/olivetin/package.nix
index 6da706e5c1a9..90b5bb036013 100644
--- a/pkgs/by-name/ol/olivetin/package.nix
+++ b/pkgs/by-name/ol/olivetin/package.nix
@@ -151,6 +151,7 @@ buildGoModule (
         "CVE-2026-30224: Session Fixation - Logout Fails to Invalidate Server-Side Session"
         "CVE-2026-30225: RestartAction always runs actions as guest"
         "CVE-2026-30233: View permission not being checked when returning dashboards"
+        "CVE-2026-31817: Unsafe parsing of UniqueTrackingId can be used to write files"
       ];
     };
   }
