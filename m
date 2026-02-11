From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nheko: wrap app binary into bin on darwin
Date: Wed, 11 Feb 2026 14:29:16 +0000
Message-ID: <489379.c3884795327@nixpkgs.nixlore.dev>
In-Reply-To: <489379@nixpkgs.nixlore.dev>
References: <489379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489379#issuecomment-3884795327
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Here we use a binary wrapper to exec the binary inside the bundle to avoid such potential issues.

This sounds like a crude method: isn't the location of those files determined by some property in the app bundle?
I'm thinking of this sort of stuff: https://github.com/NixOS/nixpkgs/blob/d9ca3a4b73f19ea147c9d977d3dde8f612ac648f/pkgs/build-support/make-darwin-bundle/write-darwin-bundle.nix#L13
