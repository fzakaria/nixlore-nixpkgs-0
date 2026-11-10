From: "Nguyen Hong Hiep" <syaorancode@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/terminfo: add jotty
Date: Tue, 10 Nov 2026 08:32:37 +0000
Message-ID: <585998.patch.e20e45387974@nixpkgs.nixlore.dev>
In-Reply-To: <585998@nixpkgs.nixlore.dev>
References: <585998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585998/commits/e20e45387974a5ffbab2c1bee0be4a6c7e0268dd
X-GitHub-Login: justanoobcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/terminfo.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/config/terminfo.nix b/nixos/modules/config/terminfo.nix
index 15f6ffb423b0..f4ccc4a35552 100644
--- a/nixos/modules/config/terminfo.nix
+++ b/nixos/modules/config/terminfo.nix
@@ -44,6 +44,7 @@
           contour
           foot
           ghostty
+          jotty
           kitty
           mtm
           rio
