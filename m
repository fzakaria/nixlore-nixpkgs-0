From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fire: disable testFireAsyncio for Python 3.14
Date: Wed, 14 Jan 2026 19:19:56 +0000
Message-ID: <480040.c3751199276@nixpkgs.nixlore.dev>
In-Reply-To: <480040@nixpkgs.nixlore.dev>
References: <480040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480040#issuecomment-3751199276
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's only ~~four~~ three build failures that need attention:
* `python3.14-bitsandbytes-0.48.2` (triggers torchao failure)
* ~~`python3.13-sigstore-python-4.0.0`~~ #479704 (affects model-signing, kagglehub, torchtune, and executorch)
* `nitrokey-fido2-firmware-2.4.1` (needs investigation)
* `python3.14-llama-stack-client-0.2.23`
