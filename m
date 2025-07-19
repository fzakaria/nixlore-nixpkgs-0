From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql_18: 18beta1 -> 18beta2
Date: Sat, 19 Jul 2025 09:02:08 +0000
Message-ID: <426118.c3092193609@nixpkgs.nixlore.dev>
In-Reply-To: <426118@nixpkgs.nixlore.dev>
References: <426118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426118#issuecomment-3092193609
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reference I found was in this thread: https://www.postgresql.org/message-id/flat/E1u1tr8-003BbN-2E%40gemulon.postgresql.org - but the error was only "similar" not exactly the same. There's a lot more in that thread, also about some kernel stuff / bug - I did not read through that.

Edit: The thread seems to be mostly about negative numa id nodes, but you have "1", which looks legit. So might be a different issue.

If that thread doesn't help, you might be best off to just create a new bug report at https://www.postgresql.org/account/login/?next=/account/submitbug/ (which is the same as sending to https://www.postgresql.org/list/pgsql-bugs/).
