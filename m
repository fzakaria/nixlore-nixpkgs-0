From: "Theo Paris" <theo@theoparis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pkgs/top-level: add radarePlugins
Date: Sun, 05 Jul 2026 01:56:05 +0000
Message-ID: <538556.patch.9440e12ca404@nixpkgs.nixlore.dev>
In-Reply-To: <538556@nixpkgs.nixlore.dev>
References: <538556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538556/commits/9440e12ca404b34ffcb4e6230c6d6b78267ee88a
X-GitHub-Login: theoparis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Theo Paris <theo@theoparis.com>
---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a422a0b618c9..83e326474c25 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5346,6 +5346,8 @@ with pkgs;
     // (config.radare or { })
   );
 
+  radarePlugins = recurseIntoAttrs radare2.plugins;
+
   rizinPlugins = recurseIntoAttrs rizin.plugins;
 
   cutterPlugins = recurseIntoAttrs cutter.plugins;
