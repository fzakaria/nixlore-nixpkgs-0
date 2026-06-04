From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: fix tmpfiles errors when mount is noatime
Date: Thu, 04 Jun 2026 12:23:36 +0000
Message-ID: <523026.c4622090788@nixpkgs.nixlore.dev>
In-Reply-To: <523026@nixpkgs.nixlore.dev>
References: <523026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523026#issuecomment-4622090788
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still getting this while build off master:
`systemd-tmpfiles[8344]: statx(/var/empty) failed: Protocol driver not attached`

~~Can this be merged and backported to master & stable?~~
Edit: 
just saw https://www.github.com/NixOS/nixpkgs/pull/524791, sorry for ping everybody :)
