From: "itzTheMeow" <itzTheMeow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pegasus-frontend: 0-unstable-2026-07-18 -> 0-unstable-2026-10-02
Date: Fri, 02 Oct 2026 01:30:59 +0000
Message-ID: <569225.c5943904508@nixpkgs.nixlore.dev>
In-Reply-To: <569225@nixpkgs.nixlore.dev>
References: <569225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569225#issuecomment-5943904508
X-GitHub-Login: itzTheMeow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

all done, pegasus had some c++17 code that was incompatible with the new gcc16 toolchain on unstable
application before this pr doesnt build on unstable anymore either because of this

so fixes both the c++20 errors by forcing it to use 17
