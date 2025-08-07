From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/pgbackrest: Default configuration issues
Date: Thu, 07 Aug 2025 17:02:39 +0000
Message-ID: <431640.c3165048032@nixpkgs.nixlore.dev>
In-Reply-To: <431640@nixpkgs.nixlore.dev>
References: <431640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431640#issuecomment-3165048032
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For the record, I don’t believe there is a different way to backup a local PostgreSQL instance to S3 that supports PITR so if there is I’d be interested in learning.

But S3 is precisely **not** a local repo. pgBackRest has AWS / S3 support, we just don't support it (well) for the module, yet. See https://github.com/NixOS/nixpkgs/blob/428307d5155931523bf26e9784ad20606659674d/nixos/modules/services/backup/pgbackrest.nix#L102. Happy to review a PR to implement support for it, including a test with MinIO, maybe?

> If NixOS does not support the very first demo setup from the docs, this should be clearly documented and an alternative should be suggested.

Happy to review a PR here, too.
