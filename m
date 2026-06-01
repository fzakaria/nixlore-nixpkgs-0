From: "SapphoSys" <SapphoSys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nsis: 3.11 -> 3.12
Date: Mon, 01 Jun 2026 06:06:02 +0000
Message-ID: <526065.c4589980058@nixpkgs.nixlore.dev>
In-Reply-To: <526065@nixpkgs.nixlore.dev>
References: <526065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526065#issuecomment-4589980058
X-GitHub-Login: SapphoSys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> PS: Is there any documentation on why this package is marked broken on Darwin? I managed to compile [`bigtest.nsi`](https://github.com/NSIS-Dev/nsis/blob/master/Examples/bigtest.nsi?rgh-link-date=2026-05-30T18%3A30%3A33Z) with no errors.

@idleberg +1. I had to compile a Windows app using NSIS under Darwin, and was surprised to see the package marked as broken. I proceeded to continue anyway, and I haven't ran into any issues. I can file a PR to remove the "broken on Darwin" flag.
