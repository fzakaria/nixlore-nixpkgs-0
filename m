From: "RaHoni" <honisuess@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nextcloud{34,35}Packages.apps.memories: 11.1.1 -> 11.1.4
Date: Fri, 13 Nov 2026 07:28:20 +0000
Message-ID: <587545.patch.330c76464266@nixpkgs.nixlore.dev>
In-Reply-To: <587545@nixpkgs.nixlore.dev>
References: <587545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587545/commits/330c764642660432fa81d664b2aa165350fc625f
X-GitHub-Login: RaHoni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nextcloud/packages/apps/memories.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/nextcloud/packages/apps/memories.nix b/pkgs/servers/nextcloud/packages/apps/memories.nix
index 7e7b3c3bee34..c23c49d15ff2 100644
--- a/pkgs/servers/nextcloud/packages/apps/memories.nix
+++ b/pkgs/servers/nextcloud/packages/apps/memories.nix
@@ -20,9 +20,9 @@ let
       vendorHash = null;
     };
     "34" = {
-      version = "11.1.1";
-      appHash = "sha256-Wei3mzl/MrMHzIjmPV/gdt9p+Gk20rQH8VyAzX8nqzU=";
-      srcHash = "sha256-tVrWVxWtSCfo/Ao4JaYcgVxF2/CY2UgBmfzoDvTd/w4=";
+      version = "11.1.4";
+      appHash = "sha256-ObXsa/F1M0Qy6MQJoEhNqGb/+QPGNJQsyzxBgJ+QY1M=";
+      srcHash = "sha256-8ZGPfx3bQyUHoh0huuYgA5utCl69SVkRYz0+tumGOGY=";
       vendorHash = "sha256-rEJXO55TKg3GMV5/5JQsRf0tktzNQovY9ONtDFuznqk=";
     };
     "35" = latestVersionForNc."34";
