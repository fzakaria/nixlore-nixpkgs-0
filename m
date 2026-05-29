From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsync: 3.4.1 -> 3.4.3
Date: Fri, 29 May 2026 06:41:01 +0000
Message-ID: <522245.c4571636411@nixpkgs.nixlore.dev>
In-Reply-To: <522245@nixpkgs.nixlore.dev>
References: <522245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522245#issuecomment-4571636411
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if upgrading rsync is currently really the right move. I know that it fixes security bugs, but also it has quite a few reported regressions:

* https://github.com/RsyncProject/rsync/issues/897
* https://github.com/RsyncProject/rsync/issues/922
* https://github.com/RsyncProject/rsync/issues/915
* https://github.com/RsyncProject/rsync/issues/910

To me it feels to scary that we might break use cases if there are already that many regressions :/

(noticed via https://mastodon.gamedev.place/@JeremiahFieldhaven/116654345332213390)
