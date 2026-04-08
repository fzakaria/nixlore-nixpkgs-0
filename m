From: "pborzenkov" <pborzenkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/calibre-web: allow enabling individual optional features
Date: Wed, 08 Apr 2026 09:25:22 +0000
Message-ID: <474850.c4205215996@nixpkgs.nixlore.dev>
In-Reply-To: <474850@nixpkgs.nixlore.dev>
References: <474850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474850#issuecomment-4205215996
X-GitHub-Login: pborzenkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @pborzenkov, as the maintainer of this package, could you please take a look? We are now in 2026 and Kobo support is still broken by default in nixpkgs due to the missing jsonschema and pycryptodome dependencies.

I'm no longer using `calibre-web` and don't really have any capacity to maintain it in `nixpkgs`. I've filed a PR to orphan the package - https://github.com/NixOS/nixpkgs/pull/507835
