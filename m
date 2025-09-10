From: "MultisampledNight" <MultisampledNight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pynitrokey
Date: Wed, 10 Sep 2025 16:45:18 +0000
Message-ID: <438287.c3275725447@nixpkgs.nixlore.dev>
In-Reply-To: <438287@nixpkgs.nixlore.dev>
References: <438287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438287#issuecomment-3275725447
X-GitHub-Login: MultisampledNight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Given that mweinelt seems to be on hiatus (removed himself as maintainer from all packages):~~ There is an argument to be made for development environments, non-NixOS systems and the works to be on unstable.

Celery should theoretically work with click 8.2.1 since its direct dep requirements are `>=8.1.2,<9.0`, maybe it's transitively limited though. Either way this should be fixable upstream.
