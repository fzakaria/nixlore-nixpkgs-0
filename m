From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cuda-bindings: fix lib lookups
Date: Thu, 23 Apr 2026 22:25:25 +0000
Message-ID: <512828.c4308687509@nixpkgs.nixlore.dev>
In-Reply-To: <512828@nixpkgs.nixlore.dev>
References: <512828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512828#issuecomment-4308687509
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we have a test validating this?

I added more items to `pythonImportChecks`. But most importantly, `gpuCheck` is telling us if this has a chance of working correctly.
