From: "samueldr-at-cyberus" <samueldr-at-cyberus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libressl: use the host CA bundle like openssl
Date: Wed, 21 Oct 2026 21:52:56 +0000
Message-ID: <576513.c6327372568@nixpkgs.nixlore.dev>
In-Reply-To: <576513@nixpkgs.nixlore.dev>
References: <576513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576513#issuecomment-6327372568
X-GitHub-Login: samueldr-at-cyberus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It may also be questionable how `TLS_DEFAULT_CA_FILE` is being set to the package set's `cacert`, depending on what the actual semantics *within Nixpkgs* should be. (But out of scope for this PR, really.)

It should, at least, be consistent. It's kinda bad if sometimes it's under the ambient `/etc`, sometimes the whichever `cacert` it was built against.
