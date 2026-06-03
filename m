From: "philocalyst" <philocalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osu-lazer: add Darwin app bundle support
Date: Wed, 03 Jun 2026 20:40:05 +0000
Message-ID: <521962.c4616521391@nixpkgs.nixlore.dev>
In-Reply-To: <521962@nixpkgs.nixlore.dev>
References: <521962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521962#issuecomment-4616521391
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So what exactly is it that you're saying isn't functional about this? I don't play osu! But I did try all of the input events,  and ran through a game! Keyboard input is working:
https://github.com/user-attachments/assets/2684f038-4714-4071-9035-4b871986a04a

Is there an in-game keyboard event that isn't being triggered? The language here is a bit confusing to me as a non-osu player.

The tilde error is almost certainly some kind of shell expansion error. (do you use relative paths for XDG_*?)

I will swap around the final output binary for osu! so the icon remains when running nix run, however.
