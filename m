From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writers.writeCoshBin: support structured attributes
Date: Mon, 23 Nov 2026 23:12:28 +0000
Message-ID: <591876.c7116677897@nixpkgs.nixlore.dev>
In-Reply-To: <591876@nixpkgs.nixlore.dev>
References: <591876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591876#issuecomment-7116677897
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just noticed that this new `passAsFile` got introduced and I'm glad to see a PR to remove it.
There is also ongoing work to remove it from the other writers: https://github.com/NixOS/nixpkgs/pull/498938 / https://github.com/NixOS/nixpkgs/pull/556579 , which take a different path.

I'd also prefer to see `strictDeps`/`structuredAttrs` enabled from the start where appropriate (e.g. in the new `runCommandLocal` call).
