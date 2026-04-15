From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite, sqlite-analyzer: 3.51.2 -> 3.53.0
Date: Wed, 15 Apr 2026 19:32:21 +0000
Message-ID: <497715.c4254883230@nixpkgs.nixlore.dev>
In-Reply-To: <497715@nixpkgs.nixlore.dev>
References: <497715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497715#issuecomment-4254883230
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks like 3.53.0 has been released: https://sqlite.org/changes.html

Good point! Updated to `3.53.0`. Still keeping in draft as `tinysparql` is still broken. I think we can disable the test if we get no upstream answer in a reasonable time. It looks cosmetic (floating point printing precision)
