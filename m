From: "t0yv0" <t0yv0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sage: sage-tests take too long to run (24+ hrs) on aarch64-darwin
Date: Sun, 26 Jul 2026 11:51:21 +0000
Message-ID: <545650.c5083344121@nixpkgs.nixlore.dev>
In-Reply-To: <545650@nixpkgs.nixlore.dev>
References: <545650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545650#issuecomment-5083344121
X-GitHub-Login: t0yv0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some success making sure every dependency has the same ntl build. This fixes the tests: https://github.com/NixOS/nixpkgs/pull/545925
