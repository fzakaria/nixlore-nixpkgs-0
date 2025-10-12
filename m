From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: fix venv creation
Date: Sun, 12 Oct 2025 11:39:53 +0000
Message-ID: <442540.c3394224711@nixpkgs.nixlore.dev>
In-Reply-To: <442540@nixpkgs.nixlore.dev>
References: <442540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442540#issuecomment-3394224711
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So IFIUC, all _base_prefix will (realpath or not) eventually point to the correct `-env` derivation which is great!

Python should be able to figure out the correct base_prefix and prefix if passed with the correct argv0. That amazing fixup is done by @cmp in https://github.com/NixOS/nixpkgs/pull/297628. This pr is just a continuation of https://github.com/NixOS/nixpkgs/pull/297628 while minimizes the risk of regressions if we want to move this pr forward.
