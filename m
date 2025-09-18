From: "Hans Joachim Kliemeck" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Update default.nix
Date: Thu, 18 Sep 2025 18:13:46 +0000
Message-ID: <444080.patch.217414cd1efb@nixpkgs.nixlore.dev>
In-Reply-To: <444080@nixpkgs.nixlore.dev>
References: <444080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444080/commits/217414cd1efb936b7369f9400b1b2c6b5c9bca35
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ruby-modules/gem/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/ruby-modules/gem/default.nix b/pkgs/development/ruby-modules/gem/default.nix
index 5a78329ee234..5cbbfcad36d3 100644
--- a/pkgs/development/ruby-modules/gem/default.nix
+++ b/pkgs/development/ruby-modules/gem/default.nix
@@ -308,6 +308,8 @@ lib.makeOverridable (
             }
           else if type == "git" then
             src.meta.identifiers.purlParts or { };
+          else
+            { };
       }
       // meta;
     }
