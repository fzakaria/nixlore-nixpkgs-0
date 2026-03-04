From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factorio: make it possible to use `impureEnvVars` for username and token
Date: Wed, 04 Mar 2026 11:53:57 +0000
Message-ID: <491792.c3997066113@nixpkgs.nixlore.dev>
In-Reply-To: <491792@nixpkgs.nixlore.dev>
References: <491792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491792#issuecomment-3997066113
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried it on my flake and it seems to not catch the envvars.
> 
> I tried both with and without the --impure flag.

The env vars need to read by the nix-daemon not the nix CLI
