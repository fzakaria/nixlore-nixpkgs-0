From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zulip-term: 0.7.0-unstable-2025-05-19 -> 0.7.0
Date: Thu, 23 Oct 2025 04:06:42 +0000
Message-ID: <454766.patch.1011901d96c4@nixpkgs.nixlore.dev>
In-Reply-To: <454766@nixpkgs.nixlore.dev>
References: <454766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454766/commits/1011901d96c4881485763fbbccefe900b9c97b48
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zu/zulip-term/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/zu/zulip-term/package.nix b/pkgs/by-name/zu/zulip-term/package.nix
index 91dd61297ad7..3ed9b5b0e077 100644
--- a/pkgs/by-name/zu/zulip-term/package.nix
+++ b/pkgs/by-name/zu/zulip-term/package.nix
@@ -29,7 +29,7 @@ with py.pkgs;
 
 buildPythonApplication rec {
   pname = "zulip-term";
-  version = "0.7.0-unstable-2025-05-19";
+  version = "0.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
