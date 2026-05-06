From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: authentik
Date: Wed, 06 May 2026 00:23:05 +0000
Message-ID: <516785.c4384183077@nixpkgs.nixlore.dev>
In-Reply-To: <516785@nixpkgs.nixlore.dev>
References: <516785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516785#issuecomment-4384183077
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was fixed on staging by a cryptography update. See https://github.com/pyca/cryptography/pull/14319.
I suggest you open a similar PR to fix django-tenants' pyproject.toml upstream.
