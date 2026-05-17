From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Polonium removed but still supported by Plasma 6
Date: Sun, 17 May 2026 01:37:02 +0000
Message-ID: <520148.c4468787522@nixpkgs.nixlore.dev>
In-Reply-To: <520148@nixpkgs.nixlore.dev>
References: <520148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/520148#issuecomment-4468787522
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@an0t8 Since the upstream author decided to deprecate this package, I'd suggest a migration to something else, for example `kdePackages.krohnkite` instead.

Even if Polonium can be built with KF6 I'm not in favor of reviving it due to deprecation.
