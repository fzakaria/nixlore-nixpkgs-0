From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodejs-slim
Date: Thu, 03 Sep 2026 21:02:29 +0000
Message-ID: <548402.c5532093202@nixpkgs.nixlore.dev>
In-Reply-To: <548402@nixpkgs.nixlore.dev>
References: <548402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/548402#issuecomment-5532093202
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The crypto failure is 100% reproducible and is due to new openssl. It no longer fails on the input that the test expects to fail: https://github.com/openssl/openssl/commit/40083132858d571bed3c6919355aa4ace9e3e826

Debian skips the test and so should we: https://www.mail-archive.com/debian-devel-changes%40lists.debian.org/msg988370.html
