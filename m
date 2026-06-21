From: "alberand" <alberand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfsdump: fix buffer overflow crash
Date: Sun, 21 Jun 2026 10:42:17 +0000
Message-ID: <533325.c4761691787@nixpkgs.nixlore.dev>
In-Reply-To: <533325@nixpkgs.nixlore.dev>
References: <533325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533325#issuecomment-4761691787
X-GitHub-Login: alberand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Haven't tried the `-fstrict-flex-arrays` but the patch seems to work. I did some basic testing with fstests
