From: "alex-nt" <alex-nt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.libusb-package: add platform darwin
Date: Sat, 24 Jan 2026 17:16:40 +0000
Message-ID: <483361.c3795132992@nixpkgs.nixlore.dev>
In-Reply-To: <483361@nixpkgs.nixlore.dev>
References: <483361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483361#issuecomment-3795132992
X-GitHub-Login: alex-nt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tried, now they fail because my change is missing 😂. In theory, `pynecil` at least would still fail down the chain as another dependency that fails after the first one in the error has some dependency to a `linux` library. This will be fixed in the next `pynecil` release (the change to remove that dependency was already merged 2M ago [here](https://github.com/tr4nt0r/pynecil/commit/5a2463083ce1cdded4c0979bbbdc138715d4da10)). As for the other one, I have no idea.
