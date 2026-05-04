From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: Add extra substitution for `bashcompletiondir` in M4 script
Date: Mon, 04 May 2026 21:41:22 +0000
Message-ID: <516228.c4374681078@nixpkgs.nixlore.dev>
In-Reply-To: <516228@nixpkgs.nixlore.dev>
References: <516228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516228#issuecomment-4374681078
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is odd. The ISO I'm booting from has `/etc/lsb-release` as well, so its a red herring. But something is making the ZFS build script lead to a different code path to what everyone else experiences.

I've checked my NixOS configs (which are split across different repos), and they don't do anything funky with `/etc` in terms of release metadata files, `os-release`, or `lsb-release`.
