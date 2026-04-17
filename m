From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] optiland: init at 0.6.0
Date: Fri, 17 Apr 2026 12:25:54 +0000
Message-ID: <509199.c4267956916@nixpkgs.nixlore.dev>
In-Reply-To: <509199@nixpkgs.nixlore.dev>
References: <509199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509199#issuecomment-4267956916
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The final result contains a lot of stuff (lib, include, links to shiboken6 and PySide6) that I would expect to be covered by the wrapper or the underlying python derivation, but I guess that's expected / a misconception on my end?

It's a good question, we could remove these links with a more minimal `pathsToLink`, or we could make this package contain only `$out/bin/optiland`, and wrap it as wrapped already. I think it will be a bit better to not pollute user's systems with general Python libraries. What do you think?
