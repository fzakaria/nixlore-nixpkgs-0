From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] zellijPlugins: add more plugins
Date: Thu, 28 May 2026 07:15:19 +0000
Message-ID: <524984.c4561627806@nixpkgs.nixlore.dev>
In-Reply-To: <524984@nixpkgs.nixlore.dev>
References: <524984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524984#issuecomment-4561627806
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes and no.
I wouldn't mind adding all these packages to nixpkgs, **BUT** what we could also do is write a nix flake just for zellij plugins. Something like a `nixpkgs-zellij` flake. And that can package all the things.

That would mean, though, that we do not get CI and other infra from nixpkgs though...

Would that sound like a good idea to everyone? If you think this is a good idea, we could request a repository in the NixOS organisation for that flake maybe :thinking:

I think we should ask some "higher up" maintainers about how to proceed here properly!

(The same would probably be a good idea for the yazi ecosystem now that I think of it)
