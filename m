From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: man-db/groff: manpages rendering much slower after recent nixpkgs bump
Date: Mon, 27 Apr 2026 20:08:20 +0000
Message-ID: <513348.c4330113218@nixpkgs.nixlore.dev>
In-Reply-To: <513348@nixpkgs.nixlore.dev>
References: <513348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513348#issuecomment-4330113218
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think that undoing work that upstream has done in order to keep performance from a previous version is something that nixpkgs should avoid. A more sensible approach in my mind would be to offer more examples and context, so the issue can be addressed by upstream maintainers in a more holistic manner.

Sorry, I disagree. We have a pretty different workload from other distros and NixOS is pretty unique in that regard.

We also have pretty good example that affects most users of the system, so I am not sure why we need "more examples" instead of relying in `man 5 configuration.nix` alone.
