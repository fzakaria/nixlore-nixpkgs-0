From: "metakunt" <metakunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] openshell-vm-driver: Add at 0.0.116
Date: Tue, 13 Oct 2026 12:26:58 +0000
Message-ID: <573533.c6145518510@nixpkgs.nixlore.dev>
In-Reply-To: <573533@nixpkgs.nixlore.dev>
References: <573533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573533#issuecomment-6145518510
X-GitHub-Login: metakunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so quick summary. openshell-vm-driver needs the openshell binaries to build itself, that's why I overrided attr to get all the context inside it as that is part of my flake. Reading the README's this is apparently a discouraged pattern.

So here are following questions:
- What pattern should I use to get openshell-vm-driver?
- How do I handle the tests, adding the server and the gateway pulls more tests and some are flaky.

@wishstudio @MiniHarinn @bcdarwin
