From: "zaluru" <zaluru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa: No EGL / GL configurations available across GPU terminals (Kitty, Ghostty, Alacritty) on Intel Broadwell
Date: Mon, 07 Dec 2026 22:14:07 +0000
Message-ID: <557626.c7497801825@nixpkgs.nixlore.dev>
In-Reply-To: <557626@nixpkgs.nixlore.dev>
References: <557626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/557626#issuecomment-7497801825
X-GitHub-Login: zaluru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might be worth trying cleaning XDG_CACHE_HOME, fixed my issues on AMD RX 7800XT.

I encountered a similar issue with some applications (vicinae for example) crashing after updating Mesa from 26.1.8 to 26.3.1 four days ago. Pinning Mesa to the older version resolved the issue.

Today, I upgraded to 26.3.1 again, cleared XDG_CACHE_HOME, and rebooted. Everything has been working fine since then.

I suspect something in the Mesa shader cache may have become corrupted or stale after the update, have not debug that further.
