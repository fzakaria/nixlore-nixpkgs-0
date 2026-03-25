From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DISCORD: Update to 0.0.130 required
Date: Wed, 25 Mar 2026 13:06:05 +0000
Message-ID: <503361.c4126466522@nixpkgs.nixlore.dev>
In-Reply-To: <503361@nixpkgs.nixlore.dev>
References: <503361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503361#issuecomment-4126466522
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can bypass this with `home-manager`: `programs.discord.enable = true;`. That way discord can keep a little out of date (channels update twice a week or so, so you're not going to get super quick updates under nixos unless you're `overrideAttrs`'ing yourself sadly)

That being said, I'll make a PR.
