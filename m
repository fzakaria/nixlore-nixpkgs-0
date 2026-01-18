From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild switch fails with "no such user" errors when using nixos-init & userborn & mutable OverlayFS /etc
Date: Sun, 18 Jan 2026 22:08:20 +0000
Message-ID: <480020.c3765799356@nixpkgs.nixlore.dev>
In-Reply-To: <480020@nixpkgs.nixlore.dev>
References: <480020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480020#issuecomment-3765799356
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm pretty sure the issue is the transition from immutable to mutable /etc.  Where do the `etc-passwd` etc. mounts come from? Are you using some kind of impermanence setup?

> What could I do to diagnose this?

You could try building a minimal reproducer (or if you want to go further a reproducer inside a test) that shows this behaviour. Then we could debug in more detail.
