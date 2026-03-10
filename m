From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/taskchampion-sync-server: use DynamicUser after 26.05
Date: Tue, 10 Mar 2026 10:59:27 +0000
Message-ID: <494338.c4030541595@nixpkgs.nixlore.dev>
In-Reply-To: <494338@nixpkgs.nixlore.dev>
References: <494338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494338#issuecomment-4030541595
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Doesn't systemd automatically migrate that directory even?

No, it will complain about `/var/lib/taskchampion-sync-server` already exists.
