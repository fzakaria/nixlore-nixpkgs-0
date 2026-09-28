From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildstream: run the pytest suite as a NixOS VM test
Date: Mon, 28 Sep 2026 20:46:39 +0000
Message-ID: <567691.c5878213212@nixpkgs.nixlore.dev>
In-Reply-To: <567691@nixpkgs.nixlore.dev>
References: <567691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567691#issuecomment-5878213212
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Use container instead of vm if possible, see nixos/doc/manual/development/writing-nixos-tests.section.md

@NickCao As is my understanding, containers would need to have the `--privileged` flag for the FUSE devnode. Is that OK from the Nixpkgs' team's perspective?
