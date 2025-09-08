From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tesseract: fix passthru override
Date: Mon, 08 Sep 2025 13:54:37 +0000
Message-ID: <440938.c3266452743@nixpkgs.nixlore.dev>
In-Reply-To: <440938@nixpkgs.nixlore.dev>
References: <440938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440938#issuecomment-3266452743
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> falls afoul of the recently merged advice to [not make use of `overrideAttrs` in Nixpkgs](https://github.com/NixOS/nixpkgs/pull/421201).

Wasn't that more of a security concern? I don't see this as creating a new version of the package if it's merely setting `passthru`. Though undoubtedly it'd be nice to avoid it if possible.
