From: "Naxdy" <naxdy@naxdy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] osmo-hnbgw: mark as broken
Date: Sat, 11 Oct 2025 14:41:31 +0000
Message-ID: <451016.patch.cbb068d1658a@nixpkgs.nixlore.dev>
In-Reply-To: <451016@nixpkgs.nixlore.dev>
References: <451016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451016/commits/cbb068d1658a173f6563e4d2456909f48b487f61
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/osmo-hnbgw/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/os/osmo-hnbgw/package.nix b/pkgs/by-name/os/osmo-hnbgw/package.nix
index 2713c05d0a06..34f9edd90a90 100644
--- a/pkgs/by-name/os/osmo-hnbgw/package.nix
+++ b/pkgs/by-name/os/osmo-hnbgw/package.nix
@@ -56,5 +56,7 @@ stdenv.mkDerivation rec {
     license = lib.licenses.agpl3Plus;
     maintainers = [ ];
     platforms = lib.platforms.linux;
+    # fails to compile; out of date
+    broken = true;
   };
 }
