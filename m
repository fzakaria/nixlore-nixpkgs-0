From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sabnzbd: configuration options get written twice, or not at all
Date: Wed, 04 Mar 2026 14:46:50 +0000
Message-ID: <496574.c3998012774@nixpkgs.nixlore.dev>
In-Reply-To: <496574@nixpkgs.nixlore.dev>
References: <496574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496574#issuecomment-3998012774
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally I maintain my configuration through sabnzbd and not through the nixos options, so I'm not sure how reliable the settings are. I'd be happy to review a PR, but won't be looking into this myself.

My use of the module is:
```nix
services.sabnzbd = {
  enable = true;
};
```
