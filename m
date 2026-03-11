From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] olivetin: add CVE-2026-31817 to `knownVulnerabilities`
Date: Wed, 11 Mar 2026 13:08:52 +0000
Message-ID: <498868.patch.0cca63b7dafa@nixpkgs.nixlore.dev>
In-Reply-To: <498868@nixpkgs.nixlore.dev>
References: <498868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498868/commits/0cca63b7dafa7f783685d575947bda3c09701926
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
