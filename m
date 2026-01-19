From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/etc: switching configuration with `etc.overlay` breaks cwd
Date: Mon, 19 Jan 2026 03:52:44 +0000
Message-ID: <477628.c3766277460@nixpkgs.nixlore.dev>
In-Reply-To: <477628@nixpkgs.nixlore.dev>
References: <477628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477628#issuecomment-3766277460
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will be a problem for `etc.overlay` adoption and eventual switchover, because the commands that break include `git` and `nixos-rebuild`. If there is no way to prevent this issue on the mounting side, then we should move the default config location out of `/etc` and advise existing users to move their config out.
