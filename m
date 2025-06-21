From: "jghauser" <jghauser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: emulationstation-de
Date: Sat, 21 Jun 2025 15:49:22 +0000
Message-ID: <418681.c2993644876@nixpkgs.nixlore.dev>
In-Reply-To: <418681@nixpkgs.nixlore.dev>
References: <418681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418681#issuecomment-2993644876
X-GitHub-Login: jghauser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This likewise affects the `emulationstation` package (which also depends on `freeimage`). Upstream did [recognise the issue with freeimage](https://github.com/RetroPie/EmulationStation/issues/871), but it doesn't seem like replacing the dependency is a priority.
