From: "rafaelrc7" <rafaelrc7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sdrpp: fix darwin build & server mode, add options, simplify
Date: Mon, 20 Oct 2025 20:15:59 +0000
Message-ID: <452963.c3423578411@nixpkgs.nixlore.dev>
In-Reply-To: <452963@nixpkgs.nixlore.dev>
References: <452963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452963#issuecomment-3423578411
X-GitHub-Login: rafaelrc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can't reproduce it. Could it be that your `config.json` actually points to an invalid location? I tried changing mine, both with `@prefix@` in it, as well as with a concrete path to the derivation. It works in both cases.

You are right. I deleted my config.json file and tried again and it worked. It seems that the patch is fine, but maybe it is incompatible with previous behaviour? If that's true, this surpasses my nixpkgs knowledge and I don't know if this makes this update supposed to be marked as "breaking".

Anyway, with that sorted, I think the code itself is fine now.
