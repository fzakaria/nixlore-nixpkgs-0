From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/minfeatures: init from minver.nix
Date: Tue, 12 Aug 2025 13:41:55 +0000
Message-ID: <433057.c3179399741@nixpkgs.nixlore.dev>
In-Reply-To: <433057@nixpkgs.nixlore.dev>
References: <433057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433057#issuecomment-3179399741
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FWIW my personal feeling is that moving on this probably only makes sense once we actually have a new feature to add to the list

I think moving on it now makes sense, because it clearly clarifies out intent regarding "Nix 2.18". Is that actually supported or not?

I'd argue that we **don't** support Nix 2.18, because we can't easily test it. And because it's insecure and unmaintained. But we can't bump to minver 2.24, because Lix exposes a different version number. Thus - the feature-check is *already required*.
