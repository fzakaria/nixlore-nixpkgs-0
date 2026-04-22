From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs-lib/formats: use go-toml instead of yj for toml.generate, go-toml: drop allowGoReference
Date: Wed, 22 Apr 2026 10:21:51 +0000
Message-ID: <512319.c4295408867@nixpkgs.nixlore.dev>
In-Reply-To: <512319@nixpkgs.nixlore.dev>
References: <512319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512319#issuecomment-4295408867
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps it would be nice to test also yq-go ? What do you think ?

I actually checked that one, after seeing it in your PR. The thing is, its closure is a bit smaller, but actual runtime performance is even worse than remarshal was. Updated the table above to include measurements.
