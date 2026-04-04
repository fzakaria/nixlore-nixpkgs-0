From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: music-assistant: generated systemd unit leads to seccomp violation coredump
Date: Sat, 04 Apr 2026 18:41:41 +0000
Message-ID: <506696.c4187562471@nixpkgs.nixlore.dev>
In-Reply-To: <506696@nixpkgs.nixlore.dev>
References: <506696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/506696#issuecomment-4187562471
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose, yeah, you are mixing channels if you are on `25.11` and somehow managed to run `music-assitant` `v2.7.11` when the newest version on `25.11` is `v2.6.3`.

This is not supported and likely never will be. It is, however, missing documentation. See https://github.com/NixOS/nixpkgs/pull/458500#issuecomment-3524151921 for some more details on this.

You'd be better off staying with `v2.6.3` on `25.11`.
