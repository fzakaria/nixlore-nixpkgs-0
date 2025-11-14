From: "XYenon" <i@xyenon.bid>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rubyPackages: rubyzip: unpin
Date: Fri, 14 Nov 2025 09:17:34 +0000
Message-ID: <461517.patch.f298f5312ee0@nixpkgs.nixlore.dev>
In-Reply-To: <461517@nixpkgs.nixlore.dev>
References: <461517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461517/commits/f298f5312ee06e37484ec01a82fb83b4c58a0ba5
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ruby-modules/with-packages/Gemfile | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ruby-modules/with-packages/Gemfile b/pkgs/development/ruby-modules/with-packages/Gemfile
index a3a066031825..08b166f30bf1 100644
--- a/pkgs/development/ruby-modules/with-packages/Gemfile
+++ b/pkgs/development/ruby-modules/with-packages/Gemfile
@@ -135,7 +135,7 @@ gem 'ruby-lxc'
 gem 'ruby-progressbar'
 gem 'ruby-terminfo'
 gem 'ruby-vips'
-gem 'rubyzip', '~>3'
+gem 'rubyzip'
 gem 'rugged'
 gem 'sassc'
 gem 'scrypt'
