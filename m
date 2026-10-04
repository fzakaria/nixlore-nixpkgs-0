From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: quartus-prime-lite
Date: Sun, 04 Oct 2026 12:59:34 +0000
Message-ID: <569588.c5980194212@nixpkgs.nixlore.dev>
In-Reply-To: <569588@nixpkgs.nixlore.dev>
References: <569588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/569588#issuecomment-5980194212
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very long ago, we had this derivation built with `requireFile`, as back then there was no way to grab these files without an account. Here's a PR that changes the derivation to use it:

- https://github.com/NixOS/nixpkgs/pull/570140
