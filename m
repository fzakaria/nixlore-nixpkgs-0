From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchNpmDeps may need some fixes for nodejs 24
Date: Wed, 31 Dec 2025 14:49:11 +0000
Message-ID: <474535.c3702332448@nixpkgs.nixlore.dev>
In-Reply-To: <474535@nixpkgs.nixlore.dev>
References: <474535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474535#issuecomment-3702332448
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `npmFlags = [ "--legacy-peer-deps" ];` is the best workaround for now: https://github.com/NixOS/nixpkgs/pull/475608

Edit: no it didn't work for some packages
