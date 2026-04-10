From: "Bart Louwers" <bart@emeel.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: remove incorrect comment about latest Nextcloud version
Date: Fri, 10 Apr 2026 23:11:48 +0000
Message-ID: <508783.patch.30360a44d23e@nixpkgs.nixlore.dev>
In-Reply-To: <508783@nixpkgs.nixlore.dev>
References: <508783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508783/commits/30360a44d23e9d0021f999cb1b5a9c80ad4ec6db
X-GitHub-Login: louwers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/nextcloud.md | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/nextcloud.md b/nixos/modules/services/web-apps/nextcloud.md
index 0becc863590b..8fc565f64eb8 100644
--- a/nixos/modules/services/web-apps/nextcloud.md
+++ b/nixos/modules/services/web-apps/nextcloud.md
@@ -5,8 +5,7 @@ self-hostable cloud platform. The server setup can be automated using
 [services.nextcloud](#opt-services.nextcloud.enable). A
 desktop client is packaged at `pkgs.nextcloud-client`.
 
-The current default by NixOS is `nextcloud33` which is also the latest
-major version available.
+The current default by NixOS is `nextcloud33`.
 
 ## Basic usage {#module-services-nextcloud-basic-usage}
 
