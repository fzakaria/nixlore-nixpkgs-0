From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] gnome: 50.1 -> 50.2
Date: Sun, 14 Jun 2026 20:28:59 +0000
Message-ID: <530103.c4702959664@nixpkgs.nixlore.dev>
In-Reply-To: <530103@nixpkgs.nixlore.dev>
References: <530103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530103#issuecomment-4702959664
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Calls fails in `checkPhase` in GHA with `2026-06-14T19:44:20.0530563Z calls> bwrap: setting up uid map: Permission denied`, but locally builds fine for me. That should be fine.

Reply(@bobby285271): This is likely a [ubuntu-specific](https://ubuntu.com/blog/ubuntu-23-10-restricted-unprivileged-user-namespaces) failure and not a regression.
