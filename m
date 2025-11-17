From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] privatebin: always update to latest release
Date: Mon, 17 Nov 2025 15:03:56 +0000
Message-ID: <462261.c3542339930@nixpkgs.nixlore.dev>
In-Reply-To: <462261@nixpkgs.nixlore.dev>
References: <462261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462261#issuecomment-3542339930
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should this not be an update to `nix-update-script` instead so that this is fixed for everyone?

In theory, yes. However I'm not sure about the *exact* behavior of `nix-update` right now, and I'd rather not break the update script of other packages that might rely on it. I also don't have the time right now to dig deeper into the `nix-update` code, but yes, if there is a way to properly fix this for all packages without breaking anything, that should be preferred.
