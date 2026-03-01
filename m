From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mprime: 30.19b21 -> 31.04b02, modernize, add doc
Date: Sun, 01 Mar 2026 23:53:02 +0000
Message-ID: <495350.c3981332615@nixpkgs.nixlore.dev>
In-Reply-To: <495350@nixpkgs.nixlore.dev>
References: <495350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495350#issuecomment-3981332615
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this a new issue? Since it's nonfree it's not on Hydra so I don't know the previous state on Darwin.

The `macosx64/makefile` explicitly sets e.g. `CC = gcc` so it's probably set up for gcc in other ways too?
