From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] en-croissant: 0.11.1 -> 0.12.2
Date: Sun, 25 Jan 2026 12:32:47 +0000
Message-ID: <483350.c3796579146@nixpkgs.nixlore.dev>
In-Reply-To: <483350@nixpkgs.nixlore.dev>
References: <483350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483350#issuecomment-3796579146
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might just be that my sound setup is very scuffed, but sound isn't playing for me...

Running with `strace ./result/bin/en-croissant 2> log.txt` and searching in log.txt I see that it *is* accessing `/nix/store/wk0nnag2d35f0gl7l28lkhban12mkr1g-en-croissant-0.12.2/lib/en-croissant/sound/standard/Move.mp3`, but still, no sound.

---

I saw some logs upon the initial launch of the app that `lilv_world_load_directory` was searching for `lv2` directories, but it never showed up after that. Sorry, I lost the logs for that. I'm not sure if this is anything related, just a guess.
