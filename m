From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gradle{,_7,_8,_9}{,-unwrapped}: remove callPackage from all-packages.nix
Date: Sun, 31 Aug 2025 19:35:16 +0000
Message-ID: <436358.c3240363779@nixpkgs.nixlore.dev>
In-Reply-To: <436358@nixpkgs.nixlore.dev>
References: <436358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436358#issuecomment-3240363779
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> note the "rebuild: 0" labels for both linux and darwin. … a pure refactor that doesn't change any builds, so that's alright.

This is because the hash of the derivations didn't change and CI figured that out when it generated the `rebuild: 0` labels?
