From: "edenreich" <edenreich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] infer: init at 0.105.0
Date: Wed, 13 May 2026 16:48:56 +0000
Message-ID: <513418.c4443327274@nixpkgs.nixlore.dev>
In-Reply-To: <513418@nixpkgs.nixlore.dev>
References: <513418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513418#issuecomment-4443327274
X-GitHub-Login: edenreich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GraysonTinker  Ha - you're right, clearly it just needs more stars and hype 😄 Kidding. Fair point on the maturity criterion, I won't push back on it.

Honestly the "⚠️  Early Development Stage" banner in the README probably didn't help my case here - I should've 
expected that to raise exactly this flag. That's on me - I've added this warning so I can continue development without thinking too much about breaking changes, but if you try this CLI you will be surprised how good it is, I'm actually using it in some of my projects for development purposes.

For context on what I was trying to solve: I wanted a versioned way to pull infer into the Flox environments I 
use across my open source repos (semver-pinned in manifest.toml, same as go or gh), and nixpkgs looked like the path to that without standing up my own package registry. But a flake.nix in the upstream repo gets me the same outcome - Flox can install from a flake reference too - so I'll take that route for now and revisit nixpkgs inclusion once there's a real adoption story to point at.

I might also consider adding it to npm catalog.

Closing this PR for now. Thanks for the quick and thoughtful review.
