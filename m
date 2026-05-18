From: "alfarelcynthesis" <alfarelcynthesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.pysdl3: allow update script to update docfiles
Date: Mon, 18 May 2026 21:57:31 +0000
Message-ID: <516273.c4482620133@nixpkgs.nixlore.dev>
In-Reply-To: <516273@nixpkgs.nixlore.dev>
References: <516273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516273#issuecomment-4482620133
X-GitHub-Login: alfarelcynthesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

_As a side note, the doc versions are currently out of date for pysdl3 again._

I'm testing to try and get it working with manual `nixpkgs-update update ...` calls (based on the [interactive updates docs](https://nix-community.github.io/nixpkgs-update/interactive-updates/#interactive-updates)).
Not sure how to get it to use the current local state instead of the upstream state when comparing, that is breaking the tests but would be irrelevant if merged...

`nix-update --use-update-script python3Packages.pysdl.passthru.docfile.${platform}` works beautifully, at least.
