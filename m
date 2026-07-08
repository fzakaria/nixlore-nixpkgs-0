From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] cosmic-applibrary: add alias suitable for a stable release
Date: Wed, 08 Jul 2026 07:12:30 +0000
Message-ID: <539492.patch.6ac19fb835a6@nixpkgs.nixlore.dev>
In-Reply-To: <539492@nixpkgs.nixlore.dev>
References: <539492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539492/commits/6ac19fb835a6a7e608d360de8b7fc4a42363975a
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-applibrary/package.nix | 5 +++++
 1 file changed, 5 insertions(+)
 create mode 100644 pkgs/by-name/co/cosmic-applibrary/package.nix

diff --git a/pkgs/by-name/co/cosmic-applibrary/package.nix b/pkgs/by-name/co/cosmic-applibrary/package.nix
new file mode 100644
index 000000000000..2eca8c3ff7d9
--- /dev/null
+++ b/pkgs/by-name/co/cosmic-applibrary/package.nix
@@ -0,0 +1,5 @@
+{ cosmic-app-library }:
+
+cosmic-app-library.overrideAttrs (oldAttrs: {
+  pname = "cosmic-applibrary";
+})
