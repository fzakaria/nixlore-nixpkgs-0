From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] nixos/avahi: improve option description a bit
Date: Wed, 08 Apr 2026 17:31:37 +0000
Message-ID: <508012.patch.a466737f299c@nixpkgs.nixlore.dev>
In-Reply-To: <508012@nixpkgs.nixlore.dev>
References: <508012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508012/commits/a466737f299ca031f0a64f75d256483d057f8452
X-GitHub-Login: samueldr-at-cyberus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 nixos/modules/services/networking/avahi-daemon.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/avahi-daemon.nix b/nixos/modules/services/networking/avahi-daemon.nix
index b01b4b3b0eb8..6ff86daf6a9e 100644
--- a/nixos/modules/services/networking/avahi-daemon.nix
+++ b/nixos/modules/services/networking/avahi-daemon.nix
@@ -159,7 +159,7 @@ in
       description = ''
         Whether to enable wide-area service discovery.
 
-        This is currently disabled by default as a mitigation for `CVE-2024-52615`/`GHSA-x6vp-f33h-h32g`.
+        It is recommended to keep this options disabled as it exposes the system to `CVE-2024-52615`/`GHSA-x6vp-f33h-h32g`.
       '';
     };
 
