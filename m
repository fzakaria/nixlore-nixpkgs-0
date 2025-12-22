From: "brubsby" <brubsby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pfgw: init at 4.1.5
Date: Mon, 22 Dec 2025 03:08:00 +0000
Message-ID: <472590.c3680174893@nixpkgs.nixlore.dev>
In-Reply-To: <472590@nixpkgs.nixlore.dev>
References: <472590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472590#issuecomment-3680174893
X-GitHub-Login: brubsby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hopefully addressed most of the concerns. The update scripts remain complex, but I tried out nix-update and it did not rise to the challenge of these packages. Though I'd be happy to be proven wrong. nix-update SVN support lacks "latest commit" detection, and there certainly isn't a way to introspect pfgw's required gwnum version or traverse the source distributions for prime95. Though hopefully I've cleaned up the package.nix files to be a little more DRY.

I also noticed mprime's nixpkg had a neat system architecture switch, but pfgw doesn't seem to support anything other than a 64 bit linux build right now. So maybe I'll hold off on adding that to gwnum until another consumer package can support multiple architectures.
