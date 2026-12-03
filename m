From: "pkpbynum" <pkpbynum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: nixos/test-driver: expose as a python library
Date: Thu, 03 Dec 2026 15:54:20 +0000
Message-ID: <543820.c7383929174@nixpkgs.nixlore.dev>
In-Reply-To: <543820@nixpkgs.nixlore.dev>
References: <543820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543820#issuecomment-7383929174
X-GitHub-Login: pkpbynum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! Would love to see this make it in. I had a similar intention with https://github.com/NixOS/nixpkgs/pull/515095

To get type-checking to work, I ended up needing to use `toPythonModule`. With 26.11 and the new `pythonMetadataCheckHook` (https://github.com/NixOS/nixpkgs/pull/532778), my downstream "module" is now failing because the [nixos-test-driver version](https://github.com/NixOS/nixpkgs/blob/master/nixos/lib/test-driver/src/pyproject.toml#L7) is not synced. I can submit a PR to update it, but this PR feels like the more future-proof way to resolve both the type-checking issue & to ensure it the pyproject version stays in sync
