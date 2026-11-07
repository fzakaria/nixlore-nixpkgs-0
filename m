From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.anki-mac-helper: fix build and add update script
Date: Sat, 07 Nov 2026 02:41:54 +0000
Message-ID: <584031.c6701167225@nixpkgs.nixlore.dev>
In-Reply-To: <584031@nixpkgs.nixlore.dev>
References: <584031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584031#issuecomment-6701167225
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see, makes sense!

Maybe we could append the anki version instead, like `version = "0.1.1+anki${anki.version}";`, which would kinda give us both, in that the version for the package would change on each anki bump, but it'd also match the "correct" version of the package.

Does that seem cleaner than mirroring the anki version to you, and like it'd catch build issues when anki's bumped?
