From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetch{url,zip}: use basename of URL without the query string as the default derivation name
Date: Fri, 20 Mar 2026 13:53:05 +0000
Message-ID: <500862.c4098110876@nixpkgs.nixlore.dev>
In-Reply-To: <500862@nixpkgs.nixlore.dev>
References: <500862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500862#issuecomment-4098110876
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your proposal is going to impact nearly all fetchers.

https://github.com/NixOS/nixpkgs/blob/c7673e9a9a58dde446a5fe1d089d6cc12aa41238/pkgs/build-support/fetchgithub/default.nix#L115

Also FYI your celeste link doesn't work.
