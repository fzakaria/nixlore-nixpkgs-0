From: "aiotter" <aiotter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.{pytak,adsbcot,aiscot}: update, enable Darwin support, and remove unavailable package
Date: Thu, 26 Nov 2026 07:12:22 +0000
Message-ID: <589337.c7185206344@nixpkgs.nixlore.dev>
In-Reply-To: <589337@nixpkgs.nixlore.dev>
References: <589337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589337#issuecomment-7185206344
X-GitHub-Login: aiotter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbsds Thanks for checking. You're right that the PyTAK update causes the `aiscot` test failure.

The upstream source for `aiscot` 7.1.3 is unavailable (see #579930). Without a cached copy of the source, the build fails before it reaches the test phase.
I think we should remove `aiscot` from Nixpkgs. Would you prefer that I include the removal in this PR or open a separate PR for it?
