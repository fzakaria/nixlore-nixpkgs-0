From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs: pass `lib` to config function
Date: Thu, 30 Oct 2025 23:29:08 +0000
Message-ID: <457120.c3470701386@nixpkgs.nixlore.dev>
In-Reply-To: <457120@nixpkgs.nixlore.dev>
References: <457120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457120#issuecomment-3470701386
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tagging @infinisil and @ConnorBaker: this is a completely different -- and somewhat more scary -- fix for #456994 than the one @ConnorBaker proposed in #457038.

I expect this change is likely to break even more folks' configurations, e.g. if they've defined a config function like `{ pkgs }: ...` rather than `{ pkgs, ... }: ...`.
