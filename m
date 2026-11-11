From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tests/acl: fix postPatch failure
Date: Wed, 11 Nov 2026 11:53:28 +0000
Message-ID: <586406.c6795088809@nixpkgs.nixlore.dev>
In-Reply-To: <586406@nixpkgs.nixlore.dev>
References: <586406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586406#issuecomment-6795088809
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fwiw, i did know there was a nixos test when doing the bump, but actually running it tends to be impractical since acl is an stdenv rebuild, so you have to bootstrap ≈everything from scratch. but a comment might still be a useful pointer (e.g. if i had looked more closely, i might've noticed the postPatch needed an update).
