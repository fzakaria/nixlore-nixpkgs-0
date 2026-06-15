From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: elixir: elixir and erlang versions are not in sync
Date: Mon, 15 Jun 2026 14:13:16 +0000
Message-ID: <526423.c4708823712@nixpkgs.nixlore.dev>
In-Reply-To: <526423@nixpkgs.nixlore.dev>
References: <526423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526423#issuecomment-4708823712
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is not recommended to use the `erlang` and `elixir` top-level attributes, and definitely not together. Instead you should use a beam package set, and then access `beamPackages.erlang` and `beamPackages.elixir`

See the code block at the bottom of this section for an example of extending a package set with the desired elixir version:

https://nixos.org/manual/nixpkgs/unstable/#beam-structure
