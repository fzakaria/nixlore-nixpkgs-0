From: "bitbloxhub" <bitbloxhub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmeters: unstable-2025-12-15 -> 1.4.1
Date: Sat, 16 May 2026 18:07:42 +0000
Message-ID: <521029.r4304037121@nixpkgs.nixlore.dev>
In-Reply-To: <521029@nixpkgs.nixlore.dev>
References: <521029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521029#pullrequestreview-4304037121
X-GitHub-Login: bitbloxhub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packaging LGTM, but when running, it works fine for a bit and then randomly coredumps after a bunch of:
```
Protocol error 3 on object xdg_surface@<number>
```
lines for me.
After deleting the config, it does not start at all and dumps those errors.
If it works fine for other people I'll approve as it's most probably a bug specific to openmeters and my setup.
