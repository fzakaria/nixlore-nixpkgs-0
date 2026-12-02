From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/pelican-panel: enable plugin support
Date: Wed, 02 Dec 2026 10:58:04 +0000
Message-ID: <589604.c7343235828@nixpkgs.nixlore.dev>
In-Reply-To: <589604@nixpkgs.nixlore.dev>
References: <589604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589604#issuecomment-7343235828
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the issue though is if you're not using Authentik, which is my use case as well, I run kanidm for SSO/OIDC, so I need to use the Generic OIDC Providers plugin to integrate with that. (Incredibly unfortunate they decided to not integrate that into the panel.)

I've also been busy lately but I'm hoping to take a crack at the plugins problem soon.
