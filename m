From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] mdbook: 0.4.52 -> 0.5.1
Date: Wed, 17 Dec 2025 23:42:24 +0000
Message-ID: <467009.c3667605082@nixpkgs.nixlore.dev>
In-Reply-To: <467009@nixpkgs.nixlore.dev>
References: <467009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467009#issuecomment-3667605082
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @philiptaron,

Thanks for the ping.
Here's my assessment of the test failures / things done:

-----

`tests.devShellTools.nixos`
- https://github.com/NixOS/nixpkgs/pull/471839

-----

`devenv`
- https://github.com/NixOS/nixpkgs/pull/467009/commits/2ce35ff13f7bc48b421eadf94d12cf055e000383

-----

`nixVersions.git`

> I don't care about nixVersions.git

- https://github.com/NixOS/nixpkgs/pull/467009/commits/0768ca2fd9b01eafe30ffff9b066b24db4083f55

-----

`nixStatic`

Known to be maintenance-heavy and not required

-----

`engage`, `helix`, `evil-helix`, `mdbook-cmdrun`

Regressions from mdbook upgrade.

-----

That seems to cover them all. I'll add the remaining regression to the TODO.
