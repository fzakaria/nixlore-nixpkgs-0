From: "iniw" <iniw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin: stdenv manpages aren't available on devshells
Date: Thu, 27 Nov 2025 20:17:14 +0000
Message-ID: <456879.c3587183906@nixpkgs.nixlore.dev>
In-Reply-To: <456879@nixpkgs.nixlore.dev>
References: <456879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456879#issuecomment-3587183906
X-GitHub-Login: iniw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> They were removed in [8ddfc53](https://github.com/NixOS/nixpkgs/commit/8ddfc53f2ae1d102786c72cbca09b9b3eeefac8e) to reduce the number of packages (particularly Python packages) that are part of the Darwin bootstrap.

That's understandable. Would installing just the SDK's manpages (for syscalls, libc functions, etc.) be possible then? The binutils are way less important.
