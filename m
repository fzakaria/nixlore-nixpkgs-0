From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/immich: old pg_dump version used by default
Date: Mon, 01 Jun 2026 20:37:21 +0000
Message-ID: <526809.c4596317099@nixpkgs.nixlore.dev>
In-Reply-To: <526809@nixpkgs.nixlore.dev>
References: <526809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526809#issuecomment-4596317099
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why doesn't `pkgs.postgresql` use the latest version?

We always wait before bumping PostgreSQL's major version for one release cycle, because many extensions only support it *after* release... eventually. I think there were other reasons, but that's mine.
