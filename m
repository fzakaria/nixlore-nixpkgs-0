From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zam-plugins: 4.4 -> 4.5
Date: Thu, 14 May 2026 10:04:22 +0000
Message-ID: <519785.c4449689770@nixpkgs.nixlore.dev>
In-Reply-To: <519785@nixpkgs.nixlore.dev>
References: <519785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519785#issuecomment-4449689770
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to be a boost issue: https://github.com/boostorg/process/issues/480
Looks like we should either mark pulseeffects-legacy as broken, or give it an older boost version.

EDIT: I tried locally, and it indeed doesn't build with regular boost, but does build with boost187.
Here's a PR for that: https://github.com/NixOS/nixpkgs/pull/520063.
