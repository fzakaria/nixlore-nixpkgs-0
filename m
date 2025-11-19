From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] {swt,tuxguitar}: several small fixes
Date: Wed, 19 Nov 2025 08:51:01 +0000
Message-ID: <462254.c3551532272@nixpkgs.nixlore.dev>
In-Reply-To: <462254@nixpkgs.nixlore.dev>
References: <462254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462254#issuecomment-3551532272
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm OK Thanks. Indeed this fixes the `aarch64-darwin` build, and also the `tuxguitar` mavenDeps hash had to be changed. From some reason the `x86_64-darwin` swt build still doesn't work, although the hash seems to be correct, so I marked it as broken.
