From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bundler: 2.7.2 -> 4.0.4
Date: Thu, 14 May 2026 20:34:14 +0000
Message-ID: <474813.c4454514630@nixpkgs.nixlore.dev>
In-Reply-To: <474813@nixpkgs.nixlore.dev>
References: <474813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474813#issuecomment-4454514630
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> hey all 👋 are there any plans to merge this?

last time i looked into it, it would break ruby 3.3

if you want latest bundler just use bundler from latest ruby 

```
lib.getExe' ruby_4_0 "bundler"
```
