From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd: 261.3 -> 262
Date: Tue, 15 Sep 2026 10:02:31 +0000
Message-ID: <559244.c5678314394@nixpkgs.nixlore.dev>
In-Reply-To: <559244@nixpkgs.nixlore.dev>
References: <559244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559244#issuecomment-5678314394
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:ack: lets drop it. Note that we still pull it in transitively through libmicrothttpd through journal-remote.  Though I am getting more and more convinced that we should provide a separate systemd-remote package for people that want that (And use that in the journal-remote-related modules) as journal-remote is very broken and unmaintained and should not be used by anyone serious about production workloads anyway.

IDK how feasible it is to make a package that *just* contains the remote binaries. It's probably doable?
