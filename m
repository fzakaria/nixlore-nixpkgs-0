From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] podman: drop outdated comment
Date: Mon, 12 Oct 2026 20:52:39 +0000
Message-ID: <573367.patch.533acb3a33aa@nixpkgs.nixlore.dev>
In-Reply-To: <573367@nixpkgs.nixlore.dev>
References: <573367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573367/commits/533acb3a33aa9d3857ce240c7062b3ef2c669199
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/podman/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/po/podman/package.nix b/pkgs/by-name/po/podman/package.nix
index b4f15df2ebc2..8b2f316c37a7 100644
--- a/pkgs/by-name/po/podman/package.nix
+++ b/pkgs/by-name/po/podman/package.nix
@@ -11,7 +11,6 @@
   libapparmor,
   libseccomp,
   libselinux,
-  # TODO: investigate why changing from `systemd` to `systemdMinimal` breaks `podman logs`
   systemdLibs,
   nixosTests,
   python3,
