From: "MrQubo" <MrQubo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: elixir: elixir and erlang versions are not in sync
Date: Mon, 15 Jun 2026 14:57:29 +0000
Message-ID: <526423.c4709239769@nixpkgs.nixlore.dev>
In-Reply-To: <526423@nixpkgs.nixlore.dev>
References: <526423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526423#issuecomment-4709239769
X-GitHub-Login: MrQubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm aware of that. The only reason I was using them is because it's easier to write `nix-shell -p erlang -p elixir` than `nix-shell -p beamPackages.erlang -p beamPackages.elixir`, as I assumed that `elixir` is the same as `beamPackages.elixir`.

I was also thinking that deprecating these top-level attributes might be a better solution, so let's go with that PR.
