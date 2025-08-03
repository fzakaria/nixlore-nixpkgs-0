From: "Adriaan de Groot" <groot@kde.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] CI: note that the release-script is Linux-only
Date: Sun, 03 Aug 2025 13:22:16 +0000
Message-ID: <430636.patch.4126f2533ddf@nixpkgs.nixlore.dev>
In-Reply-To: <430636@nixpkgs.nixlore.dev>
References: <430636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430636/commits/4126f2533ddffceac62ac4bbe006607fffb2aa5a
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/calamares-nixos-extensions/src/ci/RELEASE.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/ci/RELEASE.sh b/pkgs/by-name/ca/calamares-nixos-extensions/src/ci/RELEASE.sh
index dd95e45deba6..b648f9f50519 100755
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/ci/RELEASE.sh
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/ci/RELEASE.sh
@@ -10,6 +10,7 @@
 # NOTE: this is largely a copy of the release script for Calamares,
 #       with not-applicable parts (such as translation-freeze) either
 #       commented-out, or skipped with if(false).
+# NOTE: this script contains Linuxisms (in particular, expects GNU mktemp(1))
 #
 # This attempts to perform the different steps of the RELEASE.md
 # document automatically. It's not tested on other machines or
