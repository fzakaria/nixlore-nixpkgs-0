From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] rubyPackages.camping: pin ~> 3
Date: Wed, 17 Sep 2025 08:01:22 +0000
Message-ID: <443679.patch.a4b2140a8cf2@nixpkgs.nixlore.dev>
In-Reply-To: <443679@nixpkgs.nixlore.dev>
References: <443679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443679/commits/a4b2140a8cf2146bd25e771399d96d4717995e99
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ruby-modules/with-packages/Gemfile | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ruby-modules/with-packages/Gemfile b/pkgs/development/ruby-modules/with-packages/Gemfile
index 3f0a4884f5c7..353504dbed5f 100644
--- a/pkgs/development/ruby-modules/with-packages/Gemfile
+++ b/pkgs/development/ruby-modules/with-packages/Gemfile
@@ -9,7 +9,7 @@ gem 'bacon'
 gem 'byebug'
 gem 'cairo'
 gem 'cairo-gobject'
-gem 'camping'
+gem 'camping', '~> 3'
 # gem 'capybara-webkit' takes too long to build right now since webkit depends on ruby
 gem 'charlock_holmes'
 gem 'cf-uaac'
