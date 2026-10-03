From: "EBADBEEF" <EBADBEEF@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zxtune: 5101 -> 5112, unbreak
Date: Sat, 03 Oct 2026 22:40:35 +0000
Message-ID: <569966.c5974245597@nixpkgs.nixlore.dev>
In-Reply-To: <569966@nixpkgs.nixlore.dev>
References: <569966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569966#issuecomment-5974245597
X-GitHub-Login: EBADBEEF
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's wrong with nix-update-script? Did the bitbucket integration break? Honestly I would consider switching to the GitHub mirror for source (seems like issues are active there too).

Does it work to add config options like that? Wouldn't that be the nixpkgs config, not the module config? Don't you have to define them as options with a type? Also wouldn't "false or true" always return true?

I will take a look at this later, but my initial reaction is that the config stuff is not the right approach but the rest is okay.
