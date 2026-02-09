From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smartmontools: split man & doc outputs
Date: Mon, 09 Feb 2026 18:31:49 +0000
Message-ID: <488726.c3873279519@nixpkgs.nixlore.dev>
In-Reply-To: <488726@nixpkgs.nixlore.dev>
References: <488726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488726#issuecomment-3873279519
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should save ~270K by default (no doc output installed in most cases) and a further 80K if you don't have the manpages. Admittedly these are small savings but why not?

The background for this is:

- https://github.com/NixOS/nixpkgs/pull/171666
