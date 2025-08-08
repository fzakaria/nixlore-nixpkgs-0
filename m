From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] firefox-unwrapped: 141.0.2 -> 141.0.3
Date: Fri, 08 Aug 2025 13:39:29 +0000
Message-ID: <431909.c3167953898@nixpkgs.nixlore.dev>
In-Reply-To: <431909@nixpkgs.nixlore.dev>
References: <431909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431909#issuecomment-3167953898
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The standard is high, because breaking Firefox will prevent the channel from advancing. That may not be the case for every package. Check `nixos/release-combined.nix` for example.

@mweinelt Thank you for taking the time to explain.

I would assume then, that this standard also applies to all transitive (build or runtime) dependencies of the kernel, bash, Qt, calamares, the Nix CLI... just to name a few.

Is there any automation which specifically identifies a PR as effecting one of the components which would prevent the release channels from advancing?
