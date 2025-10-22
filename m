From: "rafaelrc7" <rafaelrc7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sdrpp: fix darwin build & server mode, add options, simplify
Date: Wed, 22 Oct 2025 21:18:39 +0000
Message-ID: <452963.c3434238748@nixpkgs.nixlore.dev>
In-Reply-To: <452963@nixpkgs.nixlore.dev>
References: <452963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452963#issuecomment-3434238748
X-GitHub-Login: rafaelrc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Question, @rafaelrc7, as I can't reproduce the problem either with the method above. Can you please delete/move your `config.json`? I think you have an invalid path in there, and this is causing this weird behaviour. Please let the software generate a fresh config.json, or make sure your paths in the config file are starting with `@prefix@`.

So, that's the weird part. I *did* delete the config.json file before trying. However, I did not manager to reproduce it consistently as I did before now... I think this might be related to some race condition when reading the config file. Still, if you did not manage to reproduce it at all, it could be some weird issue specific to my machine too.

Anyway, even assuming the bug is there, it at least fixes itself after one try of running the program. Maybe someone else coould test this in the future to see if anyone could reproduce it. And I might try debugging it when I have more time.
