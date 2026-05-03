From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-container: use `machinectl shell` and `systemd-run`
Date: Sun, 03 May 2026 02:07:59 +0000
Message-ID: <499574.c4365182230@nixpkgs.nixlore.dev>
In-Reply-To: <499574@nixpkgs.nixlore.dev>
References: <499574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499574#issuecomment-4365182230
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Btw `machinectl shell` is kinda superceded by `systemd-run` these days as it also can open shells now

@arianvp Sure, I have no problem switching to `systemd-run` for both. Can you point me to a resource stating that `machinectl` is being superseded? Or is there no imminent threat of deprecation?

What should the command for `nixos-container shell` be? I'm guessing something like: `systemd-run -q -S -M <machine> --uid <user>`, which seems to work on my system.
