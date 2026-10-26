From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-lc: various cleanups
Date: Mon, 26 Oct 2026 12:37:39 +0000
Message-ID: <574925.c6416174023@nixpkgs.nixlore.dev>
In-Reply-To: <574925@nixpkgs.nixlore.dev>
References: <574925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574925#issuecomment-6416174023
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

entirely intentional, it's a combinator from `lib.licenses`. on my machine, on current master:
```console
$ nix eval -f . aws-lc.meta.license
{ licenseType = "compound"; licenses = [ { deprecated = false; free = true; fullName = "Apache License 2.0"; licenseType = "simple"; redistributable = true; shortName = "asl20"; spdxId = "Apache-2.0"; url = "https://spdx.org/licenses/Apache-2.0.html"; } { deprecated = false; free = true; fullName = "ISC License"; licenseType = "simple"; redistributable = true; shortName = "isc"; spdxId = "ISC"; url = "https://spdx.org/licenses/ISC.html"; } ]; operator = "OR"; }
```

are you seeing something else?
