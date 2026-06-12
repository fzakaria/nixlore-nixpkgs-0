From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/syncthing: fix defaults config and use PATCH for settings
Date: Fri, 12 Jun 2026 20:00:54 +0000
Message-ID: <529449.c4694847729@nixpkgs.nixlore.dev>
In-Reply-To: <529449@nixpkgs.nixlore.dev>
References: <529449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529449#issuecomment-4694847729
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But still, it is a bit problematic to use PATCH as that will allow all the settings that are not declared in Nix to be set to a value which is not the default, and that value will persist after startups... I'm not totally against this change

I am against this change. I want to be able to reprovision my machines from scratch and end up in the same state. This changes makes me less able to be sure about this. I'd prefer this  change be hidden behind a `mutableSettings` option (akin to our `users.mutableUsers` setting).
