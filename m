From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wiringpi: set pname and version instead of name
Date: Thu, 22 Jan 2026 11:20:46 +0000
Message-ID: <482568.c3783870207@nixpkgs.nixlore.dev>
In-Reply-To: <482568@nixpkgs.nixlore.dev>
References: <482568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482568#issuecomment-3783870207
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. When I added this package the `symlinkJoin` didn't support `pname` & `version`, only `name`.
