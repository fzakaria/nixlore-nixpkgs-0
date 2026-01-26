From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] micro: 2.0.14 -> 2.0.15
Date: Mon, 26 Jan 2026 22:25:58 +0000
Message-ID: <482254.c3802048574@nixpkgs.nixlore.dev>
In-Reply-To: <482254@nixpkgs.nixlore.dev>
References: <482254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482254#issuecomment-3802048574
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

would you be interested to try your hand in migrating micro to use `versionCheckHook`? That way a version check failure will become a build failure, which is a lot more noticeable
