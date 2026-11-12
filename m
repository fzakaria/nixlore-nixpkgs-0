From: "highghlow" <highghlow@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tor-browser: add more mirrors
Date: Thu, 12 Nov 2026 12:28:39 +0000
Message-ID: <587166.patch.31ff894c0f72@nixpkgs.nixlore.dev>
In-Reply-To: <587166@nixpkgs.nixlore.dev>
References: <587166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587166/commits/31ff894c0f72f738ef44190611edc632c6bbe8a9
X-GitHub-Login: highghlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tor-browser/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/to/tor-browser/package.nix b/pkgs/by-name/to/tor-browser/package.nix
index b6023e7e0a4e..1d54375b6ba7 100644
--- a/pkgs/by-name/to/tor-browser/package.nix
+++ b/pkgs/by-name/to/tor-browser/package.nix
@@ -111,6 +111,9 @@ let
         "https://dist.torproject.org/torbrowser/${version}/tor-browser-linux-x86_64-${version}.tar.xz"
         "https://tor.eff.org/dist/torbrowser/${version}/tor-browser-linux-x86_64-${version}.tar.xz"
         "https://tor.calyxinstitute.org/dist/torbrowser/${version}/tor-browser-linux-x86_64-${version}.tar.xz"
+        # unofficial mirrors included for censorship avoidance. always ensure pinned hashes correspond to official sources, and verify signatures when updating.
+        "mirror://sourceforge/project/tor-browser.mirror/16.0/tor-browser-linux-x86_64-${version}.tar.xz"
+        "https://cdimage.debian.org/mirror/torproject.org/dist/torbrowser/${version}/tor-browser-linux-x86_64-${version}.tar.xz"
       ];
       hash = "sha256-WzatYQwgyB+qcsryfRzToR8UoyfDILTOxYFAABa6eLA=";
     };
@@ -121,6 +124,9 @@ let
         "https://dist.torproject.org/torbrowser/${version}/tor-browser-linux-aarch64-${version}.tar.xz"
         "https://tor.eff.org/dist/torbrowser/${version}/tor-browser-linux-aarch64-${version}.tar.xz"
         "https://tor.calyxinstitute.org/dist/torbrowser/${version}/tor-browser-linux-aarch64-${version}.tar.xz"
+        # unofficial mirrors included for censorship avoidance. always ensure pinned hashes correspond to official sources, and verify signatures when updating.
+        "mirror://sourceforge/project/tor-browser.mirror/16.0/tor-browser-linux-aarch64-${version}.tar.xz"
+        "https://cdimage.debian.org/mirror/torproject.org/dist/torbrowser/${version}/tor-browser-linux-aarch64-${version}.tar.xz"
       ];
       hash = "sha256-Tup5yHpnQaR3e+9zduN0VlqUGrP3WLwyvyJCW1QXADE=";
     };
