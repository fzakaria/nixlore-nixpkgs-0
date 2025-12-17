From: "OrionOth" <OrionOth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] OpencloudOIDCwebfingerproxy: init at 1.0.0
Date: Wed, 17 Dec 2025 19:38:27 +0000
Message-ID: <459819.c3666866345@nixpkgs.nixlore.dev>
In-Reply-To: <459819@nixpkgs.nixlore.dev>
References: <459819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459819#issuecomment-3666866345
X-GitHub-Login: OrionOth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be a temporary fix given OpenCloud's desire to fix in their code at some point. I think this is really more of a patch than anything else; I don't think this belongs in nixpkgs. It's also small enough that compiling locally / setting up a cache shouldn't be a hassle. Maybe it belongs in documentation instead? Also, `services.opencloudOidcWebfingerProxy.package` should not be a string but a reference.

That said, I am very grateful for this, and will use it myself. Thanks!
