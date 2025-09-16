From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] osquery: 5.18.1 -> 5.19.0
Date: Tue, 16 Sep 2025 13:59:35 +0000
Message-ID: <443443.patch.c5a8070976f5@nixpkgs.nixlore.dev>
In-Reply-To: <443443@nixpkgs.nixlore.dev>
References: <443443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443443/commits/c5a8070976f5815a3a5f5776f2c41ab1c7920449
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/osquery/osquery/releases/tag/5.19.0

Considering this upgrade to contain security fixes due to
the vendored zlib and yara upgrades.

(cherry picked from commit 8c01dd01357e07c58ec7ebe75c1a44907d161895)
---
 pkgs/by-name/os/osquery/info.json | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/os/osquery/info.json b/pkgs/by-name/os/osquery/info.json
index a525fd791a82..e7ae2785b883 100644
--- a/pkgs/by-name/os/osquery/info.json
+++ b/pkgs/by-name/os/osquery/info.json
@@ -5,9 +5,9 @@
     },
     "osquery": {
         "fetchSubmodules": true,
-        "hash": "sha256-oNH+mDTtg4m6wnE5XBWRQHWhBasy9ssSrxA/TPCd2pI=",
+        "hash": "sha256-O5FfbPZt0cxl7Zia8gSn4xLhLyTlA9Z0SDDvGSgTTyw=",
         "owner": "osquery",
         "repo": "osquery",
-        "rev": "5.18.1"
+        "rev": "5.19.0"
     }
 }
