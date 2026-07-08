From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgresql18Packages.plpython3: ModuleNotFoundError when trying to use any python module
Date: Wed, 08 Jul 2026 20:56:48 +0000
Message-ID: <539578.c4919134019@nixpkgs.nixlore.dev>
In-Reply-To: <539578@nixpkgs.nixlore.dev>
References: <539578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539578#issuecomment-4919134019
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`postgresqlPackages.plr.tests` and `postgresqlPackages.plperl.tests` fail the same way.

https://github.com/NixOS/nixpkgs/pull/533324 seems to be the change that introduced the failure.
