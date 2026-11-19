From: "polyfloyd" <polyfloyd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shortenPerlShebang: deprecate
Date: Thu, 19 Nov 2026 19:47:17 +0000
Message-ID: <590552.c7020344138@nixpkgs.nixlore.dev>
In-Reply-To: <590552@nixpkgs.nixlore.dev>
References: <590552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590552#issuecomment-7020344138
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hurray, the CI passes now. Having a warning inside the package itself made it fail.

That did put me in a bit of a pickle: adding the warning to aliases.nix failed because the original package was still present on the top-level and there is a guard preventing that. So I just renamed the package by suffixing it with `-old`...
