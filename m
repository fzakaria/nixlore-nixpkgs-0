From: "arminius-smh" <arminius-smh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ankiAddons.anki-connect: 24.7.25.0 -> 25.9.6.0
Date: Fri, 10 Oct 2025 09:50:33 +0000
Message-ID: <449800.c3389130191@nixpkgs.nixlore.dev>
In-Reply-To: <449800@nixpkgs.nixlore.dev>
References: <449800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449800#issuecomment-3389130191
X-GitHub-Login: arminius-smh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately for this add-on in specific, it updates the version to the commit instead of tag. I'm not sure why.

https://github.com/Mic92/nix-update/blob/5a5f48412d48e336da87eff0bafe67419992db94/nix_update/version/sourcehut.py#L11-L17

It uses the latest item tag from https://git.sr.ht/~foosoft/anki-connect/rss.xml , which at least in this case only includes the commits instead of the refs, so it gets the version only from this

I guess this part in the nix-update script would need to be modified? It's still a bit odd since this doesn't seem to happen with other sourcehut packages? Or I haven't seen anything like that at least
