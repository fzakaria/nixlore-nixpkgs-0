From: "Swofty-Developments" <Swofty-Developments@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ryubing-canary: init at 1.3.309
Date: Mon, 18 May 2026 22:32:03 +0000
Message-ID: <520808.c4482819501@nixpkgs.nixlore.dev>
In-Reply-To: <520808@nixpkgs.nixlore.dev>
References: <520808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520808#issuecomment-4482819501
X-GitHub-Login: Swofty-Developments
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder whether it's viable to use the original derivation with some overrides, if that would make it easier to maintain

I tried but I might not be familiar enough with Nix to figure it out. From what I could see stable sets the dotnet sdk to 9.0 internally rather than exposing it as a function argument, so a plain override can't swap it. I could make a PR to the main ryubing package to use function arguments but I don't know the maintainers at all yet.
