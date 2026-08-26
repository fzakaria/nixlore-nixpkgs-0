From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/kea: include in settings
Date: Wed, 26 Aug 2026 22:49:38 +0000
Message-ID: <537699.c5432007154@nixpkgs.nixlore.dev>
In-Reply-To: <537699@nixpkgs.nixlore.dev>
References: <537699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/537699#issuecomment-5432007154
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no way to support this declaratively, because this is like pre-processed JSON. We can only render out Nix attrsets into structured formats, like JSON.

If you need an escape hatch like that, pass a config file instead.
