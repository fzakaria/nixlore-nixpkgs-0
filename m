From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lldap-bootstrap: init 0.6.2, lldap: add ensure options
Date: Sat, 08 Aug 2026 21:23:22 +0000
Message-ID: <425923.c5228236307@nixpkgs.nixlore.dev>
In-Reply-To: <425923@nixpkgs.nixlore.dev>
References: <425923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425923#issuecomment-5228236307
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @aanderse @bendlas would you be open to have an implementation using OpenTofu [like has been done here](https://github.com/applicative-systems/declarative-runtime) for Keycloak?

I never considered that TF could be used in this manner as well, but it makes sense. I like the idea of outsourcing the reconcilation algorithm to a battle - tested tool, with huge community support ... instead of trying to roll our own per-service.

Also: a mechanism for applying TF config to a nixos module - based service sounds a lot more fun to review then ensure options ;-)
