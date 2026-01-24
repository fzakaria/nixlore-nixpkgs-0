From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `pkgs/by-name`: nested `by-name` for package sets proof of concept
Date: Sat, 24 Jan 2026 22:04:54 +0000
Message-ID: <483432.c3795620949@nixpkgs.nixlore.dev>
In-Reply-To: <483432@nixpkgs.nixlore.dev>
References: <483432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483432#issuecomment-3795620949
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While this seems better to me than #483128, i am still more fan of the first proposed solution with `pkgs/sets` to be honest.

My main issue with this approach it that it break my expectation of `pkgs/by-name` with the introduction of nesting. Having conditional behavior with `if lib.pathIsRegularFile` seems like a bit wanky, and it would be solved by having a simple of `pkgs/sets` grouping everything together to in a flat structure.

I am also concern about the possibility of some sets being hidden from simple github navigation, as it would be the case with `lixPackageSets`, since it end up at the end of `pkgs/by-name/li` which is already truncated.
