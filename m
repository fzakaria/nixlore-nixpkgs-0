From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keepassxc: "Failed to authenticate with Quick Unlock: Polkit authorisation failed"
Date: Sat, 28 Nov 2026 20:29:50 +0000
Message-ID: <591817.c7245328172@nixpkgs.nixlore.dev>
In-Reply-To: <591817@nixpkgs.nixlore.dev>
References: <591817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/591817#issuecomment-7245328172
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A workaround I used was installing the polkit policy system-wide while keeping the app installed per-user.

I suspect the fix, then, is to have the Home Manager module suggest (a) disabling quick unlock, (b) installing KeePassXC as a system package *as well*, or (c) enabling the polkit policy in system config.
