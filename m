From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] nixos/gnome: don't restart gnome-session-monitor.service on switch
Date: Mon, 17 Aug 2026 19:18:42 +0000
Message-ID: <553542.r4953815801@nixpkgs.nixlore.dev>
In-Reply-To: <553542@nixpkgs.nixlore.dev>
References: <553542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553542#pullrequestreview-4953815801
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Change should be acceptable for the release
- Verified that `gnome-session-monitor.service` restarts when switching from 5e847c30f7b57faeabae4006db6d68891f509538 to dafbc30bf006f252f1ade23d94c1c4b22dcb4ae5 on `x86_64-linux`, killing the graphical session
- Verified that `gnome-session-monitor.service` doesn't restart when switching from [5e847c30f7b57faeabae4006db6d68891f509538 + PR diff] to [dafbc30bf006f252f1ade23d94c1c4b22dcb4ae5 + PR diff, i.e. PR head] on `x86_64-linux`

Reviewed-by: thunze <thunze@users.noreply.github.com>
