From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: add freeformType to ensureClauses option
Date: Mon, 08 Dec 2025 14:17:38 +0000
Message-ID: <467286.c3627152294@nixpkgs.nixlore.dev>
In-Reply-To: <467286@nixpkgs.nixlore.dev>
References: <467286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467286#issuecomment-3627152294
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the downside of allowing freeform only is that there is no validation, except runtime failure when trying to actually ensure things.

I'd be happy to make this freeform only *if* there'd be a build-time validation step.
