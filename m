From: "dmkhitaryan" <dmkhitaryan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mos: cannot start on login
Date: Fri, 22 May 2026 15:40:11 +0000
Message-ID: <515901.c4520121416@nixpkgs.nixlore.dev>
In-Reply-To: <515901@nixpkgs.nixlore.dev>
References: <515901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515901#issuecomment-4520121416
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Remember that `launchd` is also PID 1, so this is just listing running processes.

Right, using `sfltool dumpbtm` would have been better. But Mos correctly launches on my end during startup and the box doesn't uncheck itself on reboots. That's why I think it's not due to packaging.

> What permissions? It runs fine when I launch it manually.

In "Login Items & Extensions" to see entries that open at login, but I guess you have that set as well too? Only in that circumstance was I able to replicate the behaviour (remove login entry after checking the box -> reboot -> app doesn't launch and the box is unchecked)
