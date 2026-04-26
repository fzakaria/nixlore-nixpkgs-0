From: "jdelacroix" <jdelacroix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flow5: init at 7.55
Date: Sun, 26 Apr 2026 02:04:36 +0000
Message-ID: <504152.c4321047436@nixpkgs.nixlore.dev>
In-Reply-To: <504152@nixpkgs.nixlore.dev>
References: <504152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504152#issuecomment-4321047436
X-GitHub-Login: jdelacroix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried to use this package and it opened but would crash when trying to calculate anything. It seems like flow5 assumes LP64 but openblas in nixos-unstable defaults to ILP64. Changing the openblas import to openblasCompat fixed the problem for me.

Yes, verified that it segfaults using openblas with a tutorial project, but works as expected using openblasCompat. Made the requested change. Thanks!
