From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/redmine: Drop pidfile
Date: Thu, 16 Jul 2026 23:44:38 +0000
Message-ID: <542469.c4997509366@nixpkgs.nixlore.dev>
In-Reply-To: <542469@nixpkgs.nixlore.dev>
References: <542469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542469#issuecomment-4997509366
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is there a particular reason we need a pid given that `systemd` runs the process in the foreground and has no use for the pid file? could we simply drop this `-P` flag?

Uh, very good question. I actually just assumed that it is needed. I will do a few tests and get back here.
