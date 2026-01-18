From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/sshguard: fix, various improvements, add nixos tests
Date: Sun, 18 Jan 2026 08:49:47 +0000
Message-ID: <453278.c3765069463@nixpkgs.nixlore.dev>
In-Reply-To: <453278@nixpkgs.nixlore.dev>
References: <453278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453278#issuecomment-3765069463
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any advice on a cheap way to check sshguard works?

You could just check out the list of intruders after a while, it's supposed to be at `/var/lib/sshguard/blacklist.db`. But these days, it seems like SSH itself has its own system to block off or at least timeout intruders, so even when enabling SSHGuard for SSH you might not find any entries there. SSHGuard can be used for multiple types of services, you might see it be more active on the other ones. I explicitly disabled SSH's protection in the test to verify that SSHGuard does what it is supposed to.
