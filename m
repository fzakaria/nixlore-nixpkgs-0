From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Backintime: RuntimeError: Command crontab and fcrontab not found
Date: Fri, 13 Mar 2026 02:27:55 +0000
Message-ID: <499012.c4051926236@nixpkgs.nixlore.dev>
In-Reply-To: <499012@nixpkgs.nixlore.dev>
References: <499012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/499012#issuecomment-4051926236
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ack! I've been too lazy to backup in long time... thanks for the ping! Opened https://github.com/NixOS/nixpkgs/pull/499443, try it out when you get a chance. (I tested and made a backup on 1.5.6, but took the chance to update to 1.6.1, it runs but I haven't backed up on it yet.)

Sorry again for the breakage!

(Not to deflect responsibility, but it really annoys me people merge ryan-tm PRs with absolutely no testing. I admit I am sometimes fairly inactive, but imo it's better to have a slightly out-of-date but known good package over a newer but broken one. That's what maintainers are for.)
