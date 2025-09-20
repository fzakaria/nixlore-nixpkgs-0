From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mesa: fix building without OpenCL and hardware rendering support
Date: Sat, 20 Sep 2025 21:48:41 +0000
Message-ID: <444749.c3315281482@nixpkgs.nixlore.dev>
In-Reply-To: <444749@nixpkgs.nixlore.dev>
References: <444749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444749#issuecomment-3315281482
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you up for testing this on staging (or waiting until the upcoming staging-next merges)?

Sure.

> withVa seems okay, but does it make sense to vary it independently of galliumDrivers or should we just define it in a let like withDozen?

You could turn of VA-API support while still building the gallium drivers which support it, but I don't see why one would do that, so I would be fine with moving it to a let
