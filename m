From: "woluweb" <woluweb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qbz: Songs not playing
Date: Wed, 27 May 2026 08:54:05 +0000
Message-ID: <521513.c4552997897@nixpkgs.nixlore.dev>
In-Reply-To: <521513@nixpkgs.nixlore.dev>
References: <521513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/521513#issuecomment-4552997897
X-GitHub-Login: woluweb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to let you know: I had the same issue, even with 1.2.14 (running on Ubuntu 24.04 LTS).

Sometimes I had to click on play/pause/next/previous/whatever tens of times. Then leave it there, then try again etc.
And then suddenly the song would play (I think without the timer moving most of the time or all the time).

The issue arose ~1 month ago (in the past it was OK).
When discovering this thread, I went to Settings > Audio Backend.
Pipewire was selected.
Then I selected something else... but the dropdown does not even show Pipewire any more.

In my case, Auto or System or Alsa all seem to work.

I am sharing this information in case it would be useful to find the root cause.

Txs for this excellent application! So much appreciated :)
