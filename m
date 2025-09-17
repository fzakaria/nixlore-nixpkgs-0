From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] rubyPackages.rails pin to 8
Date: Wed, 17 Sep 2025 08:01:21 +0000
Message-ID: <443679.patch.223b2600f4c3@nixpkgs.nixlore.dev>
In-Reply-To: <443679@nixpkgs.nixlore.dev>
References: <443679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443679/commits/223b2600f4c3feb015667202d736075100e32879
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ruby-modules/with-packages/Gemfile | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ruby-modules/with-packages/Gemfile b/pkgs/development/ruby-modules/with-packages/Gemfile
index 4ab55215d8e7..3f0a4884f5c7 100644
--- a/pkgs/development/ruby-modules/with-packages/Gemfile
+++ b/pkgs/development/ruby-modules/with-packages/Gemfile
@@ -115,7 +115,7 @@ gem 'pry-doc'
 gem 'public_suffix'
 gem 'puma'
 gem 'pwntools'
-gem 'rails'
+gem 'rails', '~> 8'
 gem 'rainbow'
 # gem 'rbczmq' deprecated
 gem 'rbnacl'
