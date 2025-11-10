From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.pycookiecheat: add optional dependencies
Date: Mon, 10 Nov 2025 19:25:10 +0000
Message-ID: <459709.c3513529968@nixpkgs.nixlore.dev>
In-Reply-To: <459709@nixpkgs.nixlore.dev>
References: <459709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459709#issuecomment-3513529968
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, maybe I can make a test branch and look deeper into it. Will probably not make this change unless it's a win for both nixos and non-nixos distros (since the advantage for nixos is pretty trivial IMO, based on your description above).

EDIT: IOW I think this could potentially be *more* confusing if non-NixOS users need to install the extra *and* apt-install other system packages.
