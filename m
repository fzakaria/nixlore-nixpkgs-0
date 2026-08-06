From: "tristan957" <tristan957@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `$out/skills` vs `$out/share/$pname/skills`
Date: Thu, 06 Aug 2026 04:30:09 +0000
Message-ID: <547426.c5200399067@nixpkgs.nixlore.dev>
In-Reply-To: <547426@nixpkgs.nixlore.dev>
References: <547426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/547426#issuecomment-5200399067
X-GitHub-Login: tristan957
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thumbs up for flipping the order to `$out/share/skills/$pname`. From what I've seen, most other directories in `/share` are also do it in that order, including icons, shellcompletions, manpages, systemd units, desktop items, etc.

I think that @h7x4 has the right idea. It sounds like most people are in agreement that this path is the way forward. Sounds like we should write this up in the packaging documentation, and then try to fix offending packages?
