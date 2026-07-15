From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] endless-sky: add missing `libxext` & `libsm` deps
Date: Wed, 15 Jul 2026 22:36:32 +0000
Message-ID: <542389.c4985939760@nixpkgs.nixlore.dev>
In-Reply-To: <542389@nixpkgs.nixlore.dev>
References: <542389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542389#issuecomment-4985939760
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But note that there is another `glew` related problem that results in the game crashing on startup
```
❯ result/bin/endless-sky
2026-07-16 01:35:07 | I | Logger session beginning. Game version: 0.11.1.0. Detected operating system version: Linux 7.1.3-xanmod1 #1-NixOS SMP PREEMPT_DYNAMIC Tue Jan  1 00:00:00 UTC 1980.
2026-07-16 01:35:07 | E | Unable to initialize GLEW!
2026-07-16 01:35:09 | I | Logger session end.
```
