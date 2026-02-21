From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] qt5: facelift
Date: Sat, 21 Feb 2026 20:30:48 +0000
Message-ID: <487372.c3939397758@nixpkgs.nixlore.dev>
In-Reply-To: <487372@nixpkgs.nixlore.dev>
References: <487372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487372#issuecomment-3939397758
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `qt5.qtweb{engine,kit}` commits are irrelevant as these attributes have `meta.knownVulnerabilities` so I'm not cherry picking these commits.

Here is a `qt5.qtbase` commit sourced in this PR, but turned out to be simpler:

- https://github.com/NixOS/nixpkgs/pull/492858

Afterwards, the only remaining commit is:

- https://github.com/NixOS/nixpkgs/commit/e04ba2746ca89ee7c9bfffd2fa609e781076bbb7

Afterwards I'll try to open separate PRs for changes from #267311 .
