From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gavin-bc: 6.5.0 -> 7.1.0
Date: Sat, 11 Oct 2025 18:55:26 +0000
Message-ID: <448021.c3393588748@nixpkgs.nixlore.dev>
In-Reply-To: <448021@nixpkgs.nixlore.dev>
References: <448021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448021#issuecomment-3393588748
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Only thing I'm not sure about is removing those options, not sure if that's something people rely on.

I would prefer that people would use `overrideAttrs` for that. I'm not sure why only these build options where added, but there are a lot more.
I can add them back in if backwards-compatibility to the old package declaration is preferred.
