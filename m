From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dbus: read dbus files only from the system profile
Date: Mon, 09 Nov 2026 11:47:15 +0000
Message-ID: <573943.c6739283571@nixpkgs.nixlore.dev>
In-Reply-To: <573943@nixpkgs.nixlore.dev>
References: <573943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573943#issuecomment-6739283571
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is landing _after_ branch-off, right?

I think so, yes, seems a bit too close to branch off now.

I'm pulling out the preparatory stuff that registers more dbus packages now, to make this PR easier to review. Those can land before branch-off I think because they won't really change anything until this change also lands. But if anyone prefer to hold those too, I don't mind either.
