From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Modular services tracking
Date: Fri, 15 May 2026 00:49:22 +0000
Message-ID: <428084.c4455884598@nixpkgs.nixlore.dev>
In-Reply-To: <428084@nixpkgs.nixlore.dev>
References: <428084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428084#issuecomment-4455884598
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I really do not appreciate the Flakes comparison --- it doesn't actually make any sense.

Flakes was implemented in the Nix repo, but experimented in a bazillion other repos right away, without any migration strategy. And of course there was a ton of winking and nodding of a "who care if it is experimental, go use it!" sirt The inertia of out-of-tree usage is what has gotten Flakes to the defacto-stable state.

Modular services is a within-Nixpkgs experiment. No externally written modular services are promised anything. We've had plenty of within-Nixpkgs experimentation before, it's how most of the abstractions within Nixpkgs have happened. (Home manager or Nix Darwin might experimentally consume modular services within Nixpkgs, but that's roles reversed only 2 repos, and thus completely different.)

And besides, what is the alternative here? That was spend a bazlllion meetings trying to imagine what the perfect modular services looks like? Come on --- that's clearly never going to work, or even happen. The only way this gets done is to make it a community project where we iteratively figure out the right design, and probably tackle lots of tech debt in the process before the right design becomes possible.

Anyone that has processes concerns should lay out a *positive* vision for how a project like this *ought* to go about. It's simple not good enough to just say "not like this, not like that" and enshrine the shitty status quo of singleton services because no methodology is good enough --- no Nixpkgs NIMBYism, please.
