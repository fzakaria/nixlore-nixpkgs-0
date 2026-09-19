From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sigtool: move to an updated nix-community fork
Date: Sat, 19 Sep 2026 14:26:55 +0000
Message-ID: <564939.c5742645993@nixpkgs.nixlore.dev>
In-Reply-To: <564939@nixpkgs.nixlore.dev>
References: <564939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564939#issuecomment-5742645993
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Potential alternative approach which doesn't touch as many packages - leave the original version in place since it mostly works on basic binaries and create a sigtool2 package for new usage. (or rename the current one sigtool-bootstrap and only use it in limited scope required for sdks?)
Downside - second provider of the same command. Who knows which one will get propagated to some unexpected place one day.
I'll leave it to reviewers to decide which is better.
