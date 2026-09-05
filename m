From: "Jacka" <111729221+Jacka10086@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: add jacka10086
Date: Sat, 05 Sep 2026 02:43:30 +0000
Message-ID: <560091.patch.6df78d23f929@nixpkgs.nixlore.dev>
In-Reply-To: <560091@nixpkgs.nixlore.dev>
References: <560091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560091/commits/6df78d23f929273c61dfe553fd8a1de115f5cd75
X-GitHub-Login: Jacka10086
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                 | 5 +++++
 pkgs/by-name/ma/mac80211-hwsim-mgmt/package.nix | 3 +++
 2 files changed, 8 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b83b28f67c9d..83bae5e63836 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -12627,6 +12627,11 @@
     githubId = 47289484;
     name = "Jack Avery";
   };
+  jacka10086 = {
+    github = "Jacka10086";
+    githubId = 111729221;
+    name = "Jacka";
+  };
   jackcres = {
     email = "crespomerchano@gmail.com";
     github = "omarcresp";
diff --git a/pkgs/by-name/ma/mac80211-hwsim-mgmt/package.nix b/pkgs/by-name/ma/mac80211-hwsim-mgmt/package.nix
index 6b3b5dbfb012..e6d24a081374 100644
--- a/pkgs/by-name/ma/mac80211-hwsim-mgmt/package.nix
+++ b/pkgs/by-name/ma/mac80211-hwsim-mgmt/package.nix
@@ -25,6 +25,9 @@ stdenv.mkDerivation (finalAttrs: {
     libnl
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   installPhase = ''
     runHook preInstall
     install -Dm755 hwsim_mgmt/hwsim_mgmt $out/bin/hwsim_mgmt
