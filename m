From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_ruby_&_rubyPackages_3=5F4_=E2=86=92_4=5F0?=
Date: Wed, 12 Aug 2026 20:54:06 +0000
Message-ID: <481938.c5272681230@nixpkgs.nixlore.dev>
In-Reply-To: <481938@nixpkgs.nixlore.dev>
References: <481938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481938#issuecomment-5272681230
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yeah, this is an other legacy choice of nixpkgs infra, for now,
```
ruby_4_0.override { rubygemsSupport = false; }
```
that will keep rubygems that ships with ruby 4.0.6 which is 4.0.16

I might try, or someone is welcome to try to make that default
