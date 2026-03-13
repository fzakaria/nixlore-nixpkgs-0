From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: fix terminal corruption from background journalctl
Date: Fri, 13 Mar 2026 16:06:56 +0000
Message-ID: <498801.c4056241071@nixpkgs.nixlore.dev>
In-Reply-To: <498801@nixpkgs.nixlore.dev>
References: <498801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498801#issuecomment-4056241071
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually, doesn't this kind of defeat the purpose? We would be tailing the logs only after everything finished already, no?

You're right. Not sure why I thought the we run `systemd-run` in background too.
