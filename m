From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: 9.20.17 -> 9.20.18
Date: Mon, 26 Jan 2026 10:13:06 +0000
Message-ID: <482464.c3798814732@nixpkgs.nixlore.dev>
In-Reply-To: <482464@nixpkgs.nixlore.dev>
References: <482464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482464#issuecomment-3798814732
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`bind` with `doCheck = true` doesn't work [for a long time](https://github.com/NixOS/nixpkgs/pull/192962#issuecomment-1686567566), or at least not reliably.  On x86_64-linux, too.  Maybe it's confusing that we still keep that variant inside `.passthru.tests`.
