From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: incus
Date: Wed, 13 May 2026 07:24:12 +0000
Message-ID: <516070.c4438390163@nixpkgs.nixlore.dev>
In-Reply-To: <516070@nixpkgs.nixlore.dev>
References: <516070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516070#issuecomment-4438390163
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That shouldn't be the case. I would suspect that you're using the `incus.client` package somewhere when you should be using the `incus-lts.client` package.

The default for the `virtualisation.incus.clientPackage` option is `config.virtualisation.incus.package.client` so the client package for whatever incus package you're using. I've just validated that this works as expected for me.
