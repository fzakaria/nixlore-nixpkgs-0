From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: albert
Date: Fri, 26 Sep 2025 06:05:56 +0000
Message-ID: <445929.c3336898045@nixpkgs.nixlore.dev>
In-Reply-To: <445929@nixpkgs.nixlore.dev>
References: <445929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445929#issuecomment-3336898045
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hydra gave me a 500 when I tried https://hydra.nixos.org/search?query=albert

That's because the package is unfree, and so hydra does not build it.

Thanks for the report. Please ping the maintainers as well, next time, so they become aware of the issue.
