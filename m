From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pcre2: modernize a bit
Date: Mon, 29 Jun 2026 14:18:02 +0000
Message-ID: <531821.c4833580524@nixpkgs.nixlore.dev>
In-Reply-To: <531821@nixpkgs.nixlore.dev>
References: <531821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531821#issuecomment-4833580524
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we rebuild the entirety of stdenv every itteration. I was more saying if we are going to rebuild it it's probably best to also get the update through together. Vcunat mentioned in https://github.com/NixOS/nixpkgs/pull/379618#issuecomment-2644750422 that they didn't feel like merging the `10.45` update early so I don't know if this still applies (`10.46` had been targeted in the meantime due to a security fix afterwards).
