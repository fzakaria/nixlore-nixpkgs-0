From: "dpk" <dpk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mediawiki: Fix support for SQLite (#266761)
Date: Sat, 17 Jan 2026 08:44:53 +0000
Message-ID: <480468.c3762913559@nixpkgs.nixlore.dev>
In-Reply-To: <480468@nixpkgs.nixlore.dev>
References: <480468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480468#issuecomment-3762913559
X-GitHub-Login: dpk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ❌ 1 package failed to build:
> 
> 
> Error logs: `x86_64-linux`
> nixosTests.mediawiki.sqlite

Can you post the full test run/machine build log somewhere? The cause of this error is usually somewhere further up the log (in the installer log which is part of the `mediawiki-init` unit running)

Thanks!
