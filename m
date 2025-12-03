From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] citrix_workspace: 25.05 -> 25.08.10
Date: Wed, 03 Dec 2025 15:47:40 +0000
Message-ID: <464965.c3607510119@nixpkgs.nixlore.dev>
In-Reply-To: <464965@nixpkgs.nixlore.dev>
References: <464965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464965#issuecomment-3607510119
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The second part is expected, you need to pass an `*.ica` file to `wfica`, I think. I also get the "Add account" screen for `selfservice`, but I assume @khaneliman's white screen comes later (?)

Hmm. What WM/DE are you both using? I'm testing `selfservice` since that's how I use it, I don't use the `wfica` directly. `selfservice` will download the `ica` when i click on a machine to remote into and automatically launch it with `wfica`. I get the crash with `selfservice` unpatched, when I do my patch, I just get a blank window where the webkit stuff doesn't render due to EGL not being found properly.
