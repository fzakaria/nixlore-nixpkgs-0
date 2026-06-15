From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next-26.05 iteration 1 - 2026-06-06
Date: Mon, 15 Jun 2026 12:21:15 +0000
Message-ID: <528906.c4707863514@nixpkgs.nixlore.dev>
In-Reply-To: <528906@nixpkgs.nixlore.dev>
References: <528906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528906#issuecomment-4707863514
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pretty confident https://github.com/NixOS/nixpkgs/pull/525338 broke this.

> Not sure if it's preffered to backport this or not since the changes don't seem to be breaking.

That turned out to be not true. Will pick https://github.com/valkey-io/valkey-py/commit/df5c44903dc8e2dda733e5576324ba0ff8c4c6a0 shortly via staging.
