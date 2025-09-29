From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby_3_4: 3.4.5 -> 3.4.6
Date: Mon, 29 Sep 2025 22:17:07 +0000
Message-ID: <443330.c3349240811@nixpkgs.nixlore.dev>
In-Reply-To: <443330@nixpkgs.nixlore.dev>
References: <443330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443330#issuecomment-3349240811
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NickCao pkg config file is in same location and content looks good


```
--- old/lib/pkgconfig/ruby-3.4.pc       1970-01-01 10:00:01.000000000 +1000
+++ result/lib/pkgconfig/ruby-3.4.pc    1970-01-01 10:00:01.000000000 +1000
@@ -1,6 +1,6 @@
 MAJOR=3
 MINOR=4
-TEENY=5
+TEENY=6
 ruby_version=3.4.0
 RUBY_API_VERSION=${MAJOR}.${MINOR}
 RUBY_PROGRAM_VERSION=${MAJOR}.${MINOR}.${TEENY}
@@ -9,9 +9,9 @@

 RUBY_BASE_NAME=ruby
 RUBY_VERSION_NAME=${RUBY_BASE_NAME}-${ruby_version}
-RUBY_SO_NAME=ruby-3.4.5
+RUBY_SO_NAME=ruby-3.4.6
 RUBY_INSTALL_NAME=${RUBY_BASE_NAME}
-prefix=/nix/store/0dnnmyp9ad0asymlrwib42qh6rcgkdcn-ruby-3.4.5
+prefix=/nix/store/fyqkgmfdkkq7glylg4jng6npzcxvzy12-ruby-3.4.6
 exec_prefix=${prefix}
 bindir=${exec_prefix}/bin
 libdir=${exec_prefix}/lib
```
