From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hammerspoon: init at 1.1.0
Date: Sat, 10 Jan 2026 10:08:06 +0000
Message-ID: <477520.c3732325846@nixpkgs.nixlore.dev>
In-Reply-To: <477520@nixpkgs.nixlore.dev>
References: <477520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477520#issuecomment-3732325846
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ### xcbuild
> 
> Segfaults when building. The build log shows `warning: object version 54 may be unsupported` before crashing. The [package](https://github.com/facebook/xcbuild?rgh-link-date=2026-01-09T17%3A48%3A56Z) has been unmaintained since 2019, predating this xcode project format.
> Build log
>
> Source at: [`hammerspoon-build-from-source` branch](https://github.com/bearoffwork/nixpkgs/tree/hammerspoon-build-from-source/pkgs/by-name/ha/hammerspoon/package.nix?rgh-link-date=2026-01-09T17%3A48%3A56Z).

@NixOS/darwin-maintainers You have been pinged for this before in the [stats pr](https://github.com/NixOS/nixpkgs/pull/333546). Is there a fix/solution to this yet?

> Given these constraints, would the upstream binary approach be acceptable?

Since it's opensource it would be best to wait for a solution before upstreaming this as binary can cause many problems such as supply chain attacks and vendored outdated dependacies, as stated by my [review comment](https://github.com/NixOS/nixpkgs/pull/477520#pullrequestreview-3637628212).
