From: "rnhmjoj" <rnhmjoj@eurofusion.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/18] aliases: warn about the conversion of vapoursynth to python
Date: Wed, 07 Oct 2026 07:01:08 +0000
Message-ID: <571200.patch.4ab296d10fd8@nixpkgs.nixlore.dev>
In-Reply-To: <571200@nixpkgs.nixlore.dev>
References: <571200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571200/commits/4ab296d10fd80bd1485e420b1bdf7dc30118b66e
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/aliases.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index d78e0b5a2212..4b9826c4f6d2 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2901,8 +2901,13 @@ mapAliases {
   vacuum = throw "'vacuum' has been removed as upstream Vacuum-IM has been unmaintained since December 2021"; # Added 2026-04-26
   valum = throw "'valum' has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-01
   vamp.vampSDK = throw "'vamp.vampSDK' has been renamed to/replaced by 'vamp-plugin-sdk'"; # Converted to throw 2025-10-27
+  vapoursynth = throw "VapourSynth is now a Python package, use 'python3Packages.vapoursynth' for 'vspipe' and 'python3.withPackages' to create a VapourSynth environment with plugins"; # Added 2026-11-10
+  vapoursynth-bestsource = throw "vapoursynth-bestsource is now a Python package, use 'python3.withPackages' to create a VapourSynth environment with plugins"; # Added 2026-11-10
+  vapoursynth-eedi3 = throw "vapoursynth-eedi3 is now a Python package, use 'python3.withPackages' to create a VapourSynth environment with plugins"; # Added 2026-11-10
+  vapoursynth-mvtools = throw "vapoursynth-mvtools is now a Python package, use 'python3.withPackages' to create a VapourSynth environment with plugins"; # Added 2026-11-10
   vapoursynth-nnedi3 = throw "'vapoursynth-nnedi3' has been removed per upstream. Use vapoursynth-znedi3 instead."; # Added 2026-04-20
   vapoursynth-nnedi3cl = throw "'vapoursynth-nnedi3' has been removed as it was archived upstream and no longer supports the latest vapoursynth."; # Added 2026-11-10
+  vapoursynth-znedi3 = throw "vapoursynth-znedi3 is now a Python package, use 'python3.withPackages' to create a VapourSynth environment with plugins"; # Added 2026-11-10
   varnish60 = throw "varnish 6.0 has been removed as it used unmaintaned dependencies. Please upgrade to 'varnish80' or 'vinyl-cache_9'."; # Added 2026-05-29
   varnish60Packages = throw "varnish 6.0 has been removed as it used unmaintained dependencies.  Please upgrade to 'varnish80' or 'vinyl-cache_9'."; # Added 2026-05-29
   varnish77 = throw "varnish 7.7 is EOL. Please upgrade to 'varnish80' or 'vinyl-cache_9'."; # Added 2026-05-01
