From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin: stdenv manpages aren't available on devshells
Date: Thu, 27 Nov 2025 20:40:13 +0000
Message-ID: <456879.c3587225006@nixpkgs.nixlore.dev>
In-Reply-To: <456879@nixpkgs.nixlore.dev>
References: <456879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456879#issuecomment-3587225006
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's understandable. Would installing just the SDK's manpages (for syscalls, libc functions, etc.) be possible then? The binutils are way less important.

I’d prefer to get them from the source release instead of from the SDK if we can, but that should be possible.

These would be for packages that aren’t currently packaged (like Libc, etc). The existing source releases should install the man pages when we have them.
