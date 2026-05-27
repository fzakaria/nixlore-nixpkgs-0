From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] Cosmic stable 1.0.14
Date: Wed, 27 May 2026 16:49:33 +0000
Message-ID: <524670.c4556659566@nixpkgs.nixlore.dev>
In-Reply-To: <524670@nixpkgs.nixlore.dev>
References: <524670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524670#issuecomment-4556659566
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How do you propose I diff the `cargoDeps` results?
>
> I'm guessing you want me to do this?
> 1. Generate one `cargoHash` with an empty hash.
> 2. Use the hash from step 1 and build the vendor drv.
> 3. Do step 1 again, get a new hash.
> 4. Use the hash from step 3 and build the vendor drv.
> 5. Diff vendor drvs from step 2 and 4.

Diff the output paths, but yes.
