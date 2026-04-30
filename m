From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbd: 3.25 -> 3.27.0
Date: Thu, 30 Apr 2026 21:56:23 +0000
Message-ID: <515194.c4356428787@nixpkgs.nixlore.dev>
In-Reply-To: <515194@nixpkgs.nixlore.dev>
References: <515194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515194#issuecomment-4356428787
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the systemd hardening setup is not compatible with this version. I don't feel like I should make larger changes since I don't know what I'm doing with it, so closing this and leaving it for you @NickCao, but fyi https://github.com/NetworkBlockDevice/nbd/commit/aec764d3484d582f5dc7513719bdeeb9453f8297 looks like a security fix.
