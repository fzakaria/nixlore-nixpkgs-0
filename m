From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: $out/share/pixmaps isn't in line with freedesktop specification
Date: Mon, 13 Apr 2026 16:28:49 +0000
Message-ID: <428824.c4238011484@nixpkgs.nixlore.dev>
In-Reply-To: <428824@nixpkgs.nixlore.dev>
References: <428824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428824#issuecomment-4238011484
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably nobody wants broken/missing icons as a regression in a stable release.

Per #503391, after `2026-04-27 07:00 UTC` breaking changes will be restricted; in terms of rebuild impact, a PR triggering **thousands** of rebuilds is usually harder to land than one triggering **dozens**.

So if you still want the “patch/extend hicolor-icon-theme” route, it should be done ASAP; otherwise merging my 512x512 scaling fix (#508397) is the safer option.
