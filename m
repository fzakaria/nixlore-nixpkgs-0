From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/utils: Add support for LoadCredential= with genJqSecretsReplacementSnippet
Date: Thu, 06 Nov 2025 20:02:37 +0000
Message-ID: <453185.c3499186494@nixpkgs.nixlore.dev>
In-Reply-To: <453185@nixpkgs.nixlore.dev>
References: <453185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453185#issuecomment-3499186494
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Also, do you mind implementing this for Immich or should I push a commit to your branch doing so?
> 
> Do we want to have that in this PR?

I think it would be good to have it in the same PR so that we have a module to test the functionality with.
Feel free to remove the old `secretSettings` option and add `mkRemovedOptionModule`.
