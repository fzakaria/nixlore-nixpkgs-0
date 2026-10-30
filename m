From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pywizlight: 0.6.6 -> 0.6.3
Date: Fri, 30 Oct 2026 16:45:32 +0000
Message-ID: <576178.c6528201609@nixpkgs.nixlore.dev>
In-Reply-To: <576178@nixpkgs.nixlore.dev>
References: <576178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576178#issuecomment-6528201609
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Done: pywizlight itself is back at 0.6.3 and the Home Assistant override is gone. I set `skipBulkUpdate` so the bot doesn't bump it again; the comment says to update once the wiz manifest requires >= 0.6.4 (home-assistant/core#177502). `python3Packages.pywizlight` (its own tests) and `home-assistant.tests.components.wiz` (59 passed) build on current master, x86_64 and aarch64.

On the upstream test: the dual-zone PR has to handle the list form anyway, so I'll ask there for a test that uses a real `PilotParser` instead of the mock.

(Drafted with Claude Code.)
