From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration-ng: avoid crashing when fds are closed by using `log::`
Date: Tue, 07 Apr 2026 07:23:26 +0000
Message-ID: <503032.c4197235809@nixpkgs.nixlore.dev>
In-Reply-To: <503032@nixpkgs.nixlore.dev>
References: <503032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503032#issuecomment-4197235809
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we not need to mask sighup, in the case where an SSH connection is dropped, thus the process loses its controlling terminal?

That might _also_ be an interesting improvement, though it doesn't seem necessary for the scenario in the NixOS test in this PR.
