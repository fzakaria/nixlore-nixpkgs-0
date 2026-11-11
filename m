From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixVersions.stable: nix_2_34 -> nix_2_35
Date: Wed, 11 Nov 2026 21:59:31 +0000
Message-ID: <586188.c6808049186@nixpkgs.nixlore.dev>
In-Reply-To: <586188@nixpkgs.nixlore.dev>
References: <586188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586188#issuecomment-6808049186
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This broke nix-serve. As nix-serve is not really maintained anymore, I think we should drop it or someone starts to maintain it.

Indeed, perl bindings have been removed. @Ericson2314 asked @edolstra some months ago wrt to nix-serve and it wasn't considered worth maintaining. Dropping is the best approach. nix-serve-ng is unmaintained too. harmonia is probably the best replacement in that regard.
