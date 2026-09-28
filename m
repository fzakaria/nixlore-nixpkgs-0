From: "Peter Kaukov" <peter@kaukov.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqlit-tui: update python dependencies list
Date: Mon, 28 Sep 2026 19:35:55 +0000
Message-ID: <567988.patch.77b04310cc5d@nixpkgs.nixlore.dev>
In-Reply-To: <567988@nixpkgs.nixlore.dev>
References: <567988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567988/commits/77b04310cc5dc617d44793f7f0ec78aff1aa5dd0
X-GitHub-Login: Kaukov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This uses the correct MySQL connector dependency. It also pulls in
paramiko v3 instead of the latest version in order to have working SSH
tunneling support.
---
 pkgs/by-name/sq/sqlit-tui/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sq/sqlit-tui/package.nix b/pkgs/by-name/sq/sqlit-tui/package.nix
index 6fbc4d230f83..821ad8c02301 100644
--- a/pkgs/by-name/sq/sqlit-tui/package.nix
+++ b/pkgs/by-name/sq/sqlit-tui/package.nix
@@ -32,10 +32,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
     docker
     duckdb
     keyring
-    mysql-connector-python
     oracledb
-    paramiko
+    paramiko_3
     psycopg2
+    pymysql
     pyodbc
     pyperclip
     pytz
