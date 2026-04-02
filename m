From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docstrfmt: 1.11.0 -> 2.0.2
Date: Thu, 02 Apr 2026 19:20:01 +0000
Message-ID: <505862.c4179983697@nixpkgs.nixlore.dev>
In-Reply-To: <505862@nixpkgs.nixlore.dev>
References: <505862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505862#issuecomment-4179983697
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I had no idea why it needs two type stubs for one package, so I just did the lazy work of removing one.

Indeed it is peculiar, and it'd be nice if upstream had used only `types-docutils` as it seems to be more maintained. I'll add it to the questions of https://github.com/LilSpazJoekp/docstrfmt/issues/186 .

> Seems I need a primer for python packaging 😄

The decisions I made were not that trivial :).
