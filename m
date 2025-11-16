From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: All user passwords removed after update
Date: Sun, 16 Nov 2025 02:00:53 +0000
Message-ID: <462033.c3537365216@nixpkgs.nixlore.dev>
In-Reply-To: <462033@nixpkgs.nixlore.dev>
References: <462033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462033#issuecomment-3537365216
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hearing that reverting to an older generation didnt fix things just tells me that it was likely due to the power off.

Though to be sure, here's an experiment:

1. Chroot into your device and fix your passwords
2. Load into the old generation, confirm things work
3. Load into the new generation

If it breaks yet again by 3, then it really was a generation issue, in which case you should link your config so we can diagnose better. Otherwise, it was corruption due to the sudden power outage.
