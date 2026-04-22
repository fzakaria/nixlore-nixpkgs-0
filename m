From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: avoid crashing when fds are closed during switch by using `systemd-run --wait --verbose` instead of `systemd-run --pipe`
Date: Wed, 22 Apr 2026 02:52:30 +0000
Message-ID: <506897.c4293214823@nixpkgs.nixlore.dev>
In-Reply-To: <506897@nixpkgs.nixlore.dev>
References: <506897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506897#issuecomment-4293214823
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not sure where my activation script gave idea to you that it is not fast or idempotent, or that it is interactive. It is fast and idempotent, also it is not interactive at all, it just relies being connected to the TTY to get the current shell capabilities (but this is not against any of the 3 things you said).

I was not referring to your activation script, but rather the part where you said:

> but I am sure people rely on the TTY being connected for other things too

which I took to mean others might use the full range of things that can be done with a TTY, where user interactivity is the primary sticking point that can't be recovered by connecting stc to the journal.
