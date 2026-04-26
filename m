From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.formats.toml: strings are generated in single quotes, which isn't recognized by some programs
Date: Sun, 26 Apr 2026 07:59:34 +0000
Message-ID: <513610.c4321577485@nixpkgs.nixlore.dev>
In-Reply-To: <513610@nixpkgs.nixlore.dev>
References: <513610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513610#issuecomment-4321577485
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So affected packages are at least 12 years behind the spec or just outright non-compliant.

at least for Btop and Dunst, neither of them claim to be TOML-compliant. Btop says nothing about the format (it's flat anyway), and Dunst only says ["ini-like"](https://dunst-project.org/documentation/#DESCRIPTION)

as for Stalwart, 0.16 was released last week, which switches from TOML to JSON, so let's wait for #512341 (but it could take LOOOOONG time)
