From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tests/acl: fix postPatch failure
Date: Wed, 11 Nov 2026 21:52:13 +0000
Message-ID: <586406.r5865768506@nixpkgs.nixlore.dev>
In-Reply-To: <586406@nixpkgs.nixlore.dev>
References: <586406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586406#pullrequestreview-5865768506
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

seems fine to me. diff the the makefiles in the tarballs, and indeed it looks like this change makes sense.

weirdly enough this test passes on some of my systems but not others. but given it works for pbsds and you, as well as some of my systems, good enough for me.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
