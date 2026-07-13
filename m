From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: freshrss: default-user cannot be empty but is set
Date: Mon, 13 Jul 2026 22:13:57 +0000
Message-ID: <530367.c4963270685@nixpkgs.nixlore.dev>
In-Reply-To: <530367@nixpkgs.nixlore.dev>
References: <530367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/530367#issuecomment-4963270685
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for posting your config. This made things easier.

I found the bug: `tableprefix` is either implemented or documented incorrectly by the developer (since a long time).
