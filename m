From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/authelia: use lib.types.externalPath
Date: Sun, 26 Jul 2026 16:39:34 +0000
Message-ID: <538576.c5084402006@nixpkgs.nixlore.dev>
In-Reply-To: <538576@nixpkgs.nixlore.dev>
References: <538576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538576#issuecomment-5084402006
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `secrets.*File` and `settings.log.file_path` now use
`lib.types.externalPath`, which only accepts absolute
non-store path strings. Passing an unquoted path literal
(which silently copies its contents into the Nix store)
now fails at evaluation time with a clear type error
instead of being accepted.

Sorry for another nit, but you might want to know about the git commit convention that the *title* is max 50 chars (general rule), but the body is wrapped at 72. Here it seems the body is wrapped at 56, which feels a bit cramped :-)
