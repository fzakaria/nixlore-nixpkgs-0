From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodejs-slim
Date: Fri, 04 Sep 2026 01:40:51 +0000
Message-ID: <548402.c5534461209@nixpkgs.nixlore.dev>
In-Reply-To: <548402@nixpkgs.nixlore.dev>
References: <548402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/548402#issuecomment-5534461209
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The crypto failure is 100% reproducible and is due to new openssl. It no longer fails on the input that the test expects to fail: [openssl/openssl@4008313](https://github.com/openssl/openssl/commit/40083132858d571bed3c6919355aa4ace9e3e826)
> 
> Debian skips the test and so should we: [mail-archive.com/debian-devel-changes%40lists.debian.org/msg988370.html](https://www.mail-archive.com/debian-devel-changes%40lists.debian.org/msg988370.html)

https://github.com/openssl/openssl/issues/32253
https://salsa.debian.org/js-team/nodejs/-/commit/2ac8b79df4c60108debf699cbf7e5d3ac9032261
