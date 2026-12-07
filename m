From: "zaluru" <zaluru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa: many apps fail on a new Wine prefix as it can no longer initialise OpenGL
Date: Mon, 07 Dec 2026 21:50:29 +0000
Message-ID: <578819.c7497233564@nixpkgs.nixlore.dev>
In-Reply-To: <578819@nixpkgs.nixlore.dev>
References: <578819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578819#issuecomment-7497233564
X-GitHub-Login: zaluru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I encountered a similar issue with some applications crashing after updating Mesa from 26.1.8 to 26.3.1 four days ago. Pinning Mesa to the older version resolved the issue.

Today, I upgraded to 26.3.1 again, cleared XDG_CACHE_HOME, and rebooted. Everything has been working fine since then.

I suspect something in the Mesa shader cache may have become corrupted or stale after the update, have not debug that further.

I'm not sure if your issue is related, but clearing the cache might be worth a try.
