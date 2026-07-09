From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers/team-list: remove maintainer from buildbot
Date: Thu, 09 Jul 2026 02:04:04 +0000
Message-ID: <539788.patch.44dc047ef5a0@nixpkgs.nixlore.dev>
In-Reply-To: <539788@nixpkgs.nixlore.dev>
References: <539788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539788/commits/44dc047ef5a06ebac5a5ffd5c952f553e7e1f28b
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 9e83554924dd..cc734beda277 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -104,7 +104,6 @@ with lib.maintainers;
     members = [
       lopsided98
       mic92
-      zowoq
     ];
     scope = "Maintain Buildbot CI framework";
     shortName = "Buildbot";
