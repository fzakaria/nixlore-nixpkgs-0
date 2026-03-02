From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: add a `corepack` output
Date: Mon, 02 Mar 2026 20:34:25 +0000
Message-ID: <487796.c3986771111@nixpkgs.nixlore.dev>
In-Reply-To: <487796@nixpkgs.nixlore.dev>
References: <487796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487796#issuecomment-3986771111
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So `pkgs.corepack` has been failing to build on nixos-unstable ([example](https://hydra.nixos.org/build/322106234)) and I bisected it to this PR. I'm not super familiar with the JS ecosystem but I seem to have been able to work around this by replacing `pkgs.corepack` with `pkgs.nodejs-slim.corepack` (new in this PR). Was the breakage to `pkgs.corepack` intentional? Is my workaround the right course of action?
