From: "Munksgaard" <Munksgaard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pi-coding-agent@0.78.0: Failure to build on aarch64-darwin
Date: Wed, 10 Jun 2026 07:54:41 +0000
Message-ID: <529953.c4667882224@nixpkgs.nixlore.dev>
In-Reply-To: <529953@nixpkgs.nixlore.dev>
References: <529953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529953#issuecomment-4667882224
X-GitHub-Login: Munksgaard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For context, koffi was removed in #527836. Can you try to see if it works for you if you pin nixpkgs to e.g. https://github.com/NixOS/nixpkgs/commit/a19894f2f3113778f4cdf4f83a76059a1dea0119 (the commit just before the koffi removal)?
