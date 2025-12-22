From: "eveeifyeve" <88671402+Eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] team/list: add windows github team
Date: Mon, 22 Dec 2025 19:32:56 +0000
Message-ID: <473397.patch.fd7f5d687df4@nixpkgs.nixlore.dev>
In-Reply-To: <473397@nixpkgs.nixlore.dev>
References: <473397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473397/commits/fd7f5d687df4ca397a6d00f87bf3353a48ae4c6a
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index b03b694bc5a6..02bc7c18e59e 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -997,6 +997,7 @@ with lib.maintainers;
     ];
     scope = "Maintains the windows package set";
     shortName = "Windows";
+    github = "windows";
   };
 
   xen = {
