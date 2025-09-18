From: "Hans Joachim Kliemeck" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Update default.nix
Date: Thu, 18 Sep 2025 18:13:47 +0000
Message-ID: <444080.patch.76c0543e8447@nixpkgs.nixlore.dev>
In-Reply-To: <444080@nixpkgs.nixlore.dev>
References: <444080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444080/commits/76c0543e84475b501fb59afaf30a9a09dab31a6f
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ruby-modules/gem/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ruby-modules/gem/default.nix b/pkgs/development/ruby-modules/gem/default.nix
index 5cbbfcad36d3..2618027e1827 100644
--- a/pkgs/development/ruby-modules/gem/default.nix
+++ b/pkgs/development/ruby-modules/gem/default.nix
@@ -307,7 +307,7 @@ lib.makeOverridable (
               spec = "${gemName}@${version}?platform=${platform}";
             }
           else if type == "git" then
-            src.meta.identifiers.purlParts or { };
+            src.meta.identifiers.purlParts or { }
           else
             { };
       }
