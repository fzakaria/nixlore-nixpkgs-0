From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] rubyPackages: rubyzip pin
Date: Wed, 17 Sep 2025 08:01:23 +0000
Message-ID: <443679.patch.844268ec8857@nixpkgs.nixlore.dev>
In-Reply-To: <443679@nixpkgs.nixlore.dev>
References: <443679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443679/commits/844268ec88572e92c5168c59c21e37a5fe50689b
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ruby-modules/with-packages/Gemfile | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ruby-modules/with-packages/Gemfile b/pkgs/development/ruby-modules/with-packages/Gemfile
index 353504dbed5f..a3a066031825 100644
--- a/pkgs/development/ruby-modules/with-packages/Gemfile
+++ b/pkgs/development/ruby-modules/with-packages/Gemfile
@@ -135,7 +135,7 @@ gem 'ruby-lxc'
 gem 'ruby-progressbar'
 gem 'ruby-terminfo'
 gem 'ruby-vips'
-gem 'rubyzip'
+gem 'rubyzip', '~>3'
 gem 'rugged'
 gem 'sassc'
 gem 'scrypt'
@@ -143,11 +143,11 @@ gem 'seccomp-tools'
 gem 'semian'
 gem 'sequel'
 gem 'sequel_pg'
-gem 'solargraph'
 gem 'simplecov'
 gem 'sinatra'
 gem 'slop'
 gem 'snappy'
+gem 'solargraph'
 gem 'snmp'
 gem 'sqlite3'
 gem 'standard'
