From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: Add extra substitution for `bashcompletiondir` in M4 script
Date: Mon, 04 May 2026 21:33:48 +0000
Message-ID: <516228.c4374641348@nixpkgs.nixlore.dev>
In-Reply-To: <516228@nixpkgs.nixlore.dev>
References: <516228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516228#issuecomment-4374641348
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, looking at that M4 script, it seems to use a OR expression in the switch conditional, and to reach what my system is reaching, it tests for `/etc/lsb-release`, which I do have in my `/etc`. Do you have that too?  This is for Ubuntu, as an example.

I'm testing a build in a VM now.
