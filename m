From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lua 5.4 is end of life
Date: Sat, 03 Oct 2026 14:11:16 +0000
Message-ID: <569726.c5969963555@nixpkgs.nixlore.dev>
In-Reply-To: <569726@nixpkgs.nixlore.dev>
References: <569726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/569726#issuecomment-5969963555
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think a compromise could be to ship 5.4 with an entry in `meta.knownVulnerabilities`?

Based on what I know about the Lua community, doing so would probably require a "`pcre` -> `pcre2`"-level effort.
Though that's probably overdue.

I have a draft PR to make `lua`, `lua5`, `luaPackages` into aliases here: https://github.com/NixOS/nixpkgs/pull/569839; I'll make a follow-up PR to bump those aliases to 5.5 since that change should probably go into staging instead of master.

Edit: Actually, a lua -> lua5_5 change wouldn’t trigger any rebuilds (after my PR to make it an alias) so I guess that follow-up could also target master.
