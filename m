From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.mirage-crypto-rng: fix tests on x86_64-darwin
Date: Sun, 17 May 2026 13:10:40 +0000
Message-ID: <521056.c4470768015@nixpkgs.nixlore.dev>
In-Reply-To: <521056@nixpkgs.nixlore.dev>
References: <521056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521056#issuecomment-4470768015
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that the tests already have platform specific exceptions, I'd suggest proposing this exception as a patch upstream and then applying it here which is a little more maintainable and also benefits others.
