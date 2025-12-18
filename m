From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: add freeformType to ensureClauses option
Date: Thu, 18 Dec 2025 18:43:00 +0000
Message-ID: <467286.c3671691474@nixpkgs.nixlore.dev>
In-Reply-To: <467286@nixpkgs.nixlore.dev>
References: <467286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467286#issuecomment-3671691474
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The point of adding the *freeform* attribute is that you can configure any kind of option here - so it makes no sense to *explicitly* add `connection_limit` and `password`. So at the minimum, these additions should go away again.

But I'd go further, in a second commit, and remove the existing options, too - and make that thing *only* freeform.
