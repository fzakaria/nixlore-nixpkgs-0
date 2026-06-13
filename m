From: "lunagl" <lunagl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_stalwart_0.15.5_=E2=86=92_0.16.0_(+ui,spamr?= =?utf-8?q?ules)?=
Date: Sat, 13 Jun 2026 12:31:15 +0000
Message-ID: <511880.c4698525325@nixpkgs.nixlore.dev>
In-Reply-To: <511880@nixpkgs.nixlore.dev>
References: <511880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511880#issuecomment-4698525325
X-GitHub-Login: lunagl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(note: I am not a maintainer of the stalwart module or package, but I've been working with stalwart a lot recently and might give the 0.16 package+module update a go)

> Regarding the stalwart module, would this be a good time to get rid of all of the backwards compatibility?

I'd love to, but I'm not sure whether that's acceptable in nixpkgs. I guess we could assert `cfg.stateVersion` (I hate the way `system.stateVersion` is treated in nixpkgs, but that's a different topic) to be at least 26.11 and error otherwise, forcing people to upgrade manually. It would be important to at least document a reasonable upgrade path in that case. 

~~If nobody else is working on it already, I'll get started with updating the stalwart package(s).~~ Nevermind, didn't see #512341
