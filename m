From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.keras: disable failing test
Date: Sat, 04 Jul 2026 13:54:10 +0000
Message-ID: <538342.c4882262454@nixpkgs.nixlore.dev>
In-Reply-To: <538342@nixpkgs.nixlore.dev>
References: <538342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538342#issuecomment-4882262454
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note: you apparently use `python313Packages.keras`. Now 3.14 is the default and `python3Packages.keras` won't even eval (!) – because our `tensorflow-bin` isn't ready for 3.14 yet.

Indeed, this is true. The issue is not "our `tensorflow-bin`, as upstream still does not support 3.14. We can't do much about it unfortunately.
