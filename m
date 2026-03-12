From: "Elec3137" <Elec3137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/foot: add option xdg.serverAutostart, don't hardcode package
Date: Thu, 12 Mar 2026 01:41:41 +0000
Message-ID: <493708.c4043324147@nixpkgs.nixlore.dev>
In-Reply-To: <493708@nixpkgs.nixlore.dev>
References: <493708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493708#issuecomment-4043324147
X-GitHub-Login: Elec3137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure whether you'd like to have a warning if serverAutostart is on and the default terminal is not the client, but it's not a requirement of course.

`xdg.terminal-exec` is not used often enough for that to be needed, I think.

> (Before merging we should rebase so that the history represents the intended changes not the review history!)

It looks like usually committers squash it all into one commit, which I think would do fine for this PR. That reminds me: I need to fix the title again.
