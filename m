From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] rubyPackages.*: set meta.generated = true;
Date: Fri, 05 Jun 2026 08:28:06 +0000
Message-ID: <528290.patch.dc4048a6a7d5@nixpkgs.nixlore.dev>
In-Reply-To: <528290@nixpkgs.nixlore.dev>
References: <528290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528290/commits/dc4048a6a7d51aa02b0290c3edd95f79814546d7
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/development/ruby-modules/gem/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/ruby-modules/gem/default.nix b/pkgs/development/ruby-modules/gem/default.nix
index ba2a5dddcb84..967aad42b836 100644
--- a/pkgs/development/ruby-modules/gem/default.nix
+++ b/pkgs/development/ruby-modules/gem/default.nix
@@ -308,6 +308,7 @@ lib.makeOverridable (
         # default to Ruby's platforms
         platforms = ruby.meta.platforms;
         mainProgram = gemName;
+        generated = true;
       }
       // meta;
     }
