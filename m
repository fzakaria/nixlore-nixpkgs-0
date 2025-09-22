From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: julia: packages precompile even after build stage when using `withPackages`
Date: Mon, 22 Sep 2025 23:48:40 +0000
Message-ID: <445298.c3321917247@nixpkgs.nixlore.dev>
In-Reply-To: <445298@nixpkgs.nixlore.dev>
References: <445298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445298#issuecomment-3321917247
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @Vortriz -- this tends to happen when Julia picks a different depot to precompile into from the one in the Nix store. Do you have a depot in `~/.julia`?

Did this work for you properly before https://github.com/NixOS/nixpkgs/pull/433332? If so that would be a regression.
