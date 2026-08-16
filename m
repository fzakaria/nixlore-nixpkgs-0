From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchurl: enable strictDeps, rework mirrorsFile
Date: Sun, 16 Aug 2026 11:19:13 +0000
Message-ID: <552662.c5307173569@nixpkgs.nixlore.dev>
In-Reply-To: <552662@nixpkgs.nixlore.dev>
References: <552662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552662#issuecomment-5307173569
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's room for cleanup to be sure. I don't know how much you want to overhaul, but this latest commit at least gets rid of the grepping over `set` output.

Could we use `writeTextFile` instead, while computing the contents of the file on the nix side, without complications?
