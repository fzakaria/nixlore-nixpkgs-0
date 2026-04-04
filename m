From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/services: move portable service infrastructure out of nixos/
Date: Sat, 04 Apr 2026 09:29:41 +0000
Message-ID: <506519.c4186836360@nixpkgs.nixlore.dev>
In-Reply-To: <506519@nixpkgs.nixlore.dev>
References: <506519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506519#issuecomment-4186836360
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if this should go into `lib/`, as it's not even really connected to `lib` proper.

Maybe we should actually carry out the division into multiple "libs" that better reflects the purposes and maintenance models for these things.
- Something like https://github.com/NixOS/nixpkgs/pull/413205
  where it would be naturally separate from the core `lib`

Still inclined to merge as that could be figured out and agreed upon later.
