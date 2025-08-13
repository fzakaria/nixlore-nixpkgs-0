From: "ntninja" <ntninja@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: radicale: Should be packaged as Python library, rather than application, to allow adding plugins
Date: Wed, 13 Aug 2025 06:57:46 +0000
Message-ID: <433040.c3182421393@nixpkgs.nixlore.dev>
In-Reply-To: <433040@nixpkgs.nixlore.dev>
References: <433040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433040#issuecomment-3182421393
X-GitHub-Login: ntninja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just looked at `pkgs/by-name/po/poetry/package.nix` and from what I can tell it *does* package poetry as a Python *package* and then uses `toPythonApplication` with some override feature exposed as `passthrough.withPlugins`?
