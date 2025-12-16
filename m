From: "Tobias M" <tobias@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] changedetection-io: add missing optional dependency
Date: Tue, 16 Dec 2025 17:37:30 +0000
Message-ID: <471410.patch.7da1167a62a5@nixpkgs.nixlore.dev>
In-Reply-To: <471410@nixpkgs.nixlore.dev>
References: <471410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471410/commits/7da1167a62a58f16cd2b3702b96e0db0e7c44bee
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/changedetection-io/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ch/changedetection-io/package.nix b/pkgs/by-name/ch/changedetection-io/package.nix
index 4199f2f98b09..2635335406ff 100644
--- a/pkgs/by-name/ch/changedetection-io/package.nix
+++ b/pkgs/by-name/ch/changedetection-io/package.nix
@@ -60,10 +60,10 @@ python3.pkgs.buildPythonApplication rec {
       pluggy
       price-parser
       psutil
+      puremagic
       pyppeteer-ng
       # pyppeteerstealth
       python-engineio
-      python-magic
       python-socketio
       pytz
       referencing
