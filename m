From: "Bert-Proesmans" <Bert-Proesmans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: envoy
Date: Wed, 01 Apr 2026 20:21:12 +0000
Message-ID: <438433.c4172744476@nixpkgs.nixlore.dev>
In-Reply-To: <438433@nixpkgs.nixlore.dev>
References: <438433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438433#issuecomment-4172744476
X-GitHub-Login: Bert-Proesmans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could be fixed by [#497817](https://github.com/NixOS/nixpkgs/pull/497817)

unless i'm misunderstanding something, that PR didn't do the trick.

latest nixos-unstable eval as of today; https://hydra.nixos.org/eval/1824099?filter=envoy&compare=1824075&full=
on x64 there is a dependency failure on `*-deps.tar` derivation (but i don't really see an explicit error, this really confuses me)
on arm64 there is a dependency failure "output limit exceeded" on the `*-deps.tar` derivation.
