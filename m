From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-env: wrap python executable with --resolve-argv0
Date: Sun, 16 Nov 2025 02:46:42 +0000
Message-ID: <462090.c3537474261@nixpkgs.nixlore.dev>
In-Reply-To: <462090@nixpkgs.nixlore.dev>
References: <462090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462090#issuecomment-3537474261
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am rebuilding the whole darwin world to see if this pr does fix https://github.com/NixOS/nixpkgs/issues/461406.
For the justfication, i don't know the root cause why darwin handle's path different than linux, maybe we need to dig into cpython's source. But i will add things meaningful to the commit message.
