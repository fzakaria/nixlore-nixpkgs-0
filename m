From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: make withAWS depend only on platform's aws-c-common availability
Date: Tue, 20 Jan 2026 16:43:27 +0000
Message-ID: <481994.c3773888741@nixpkgs.nixlore.dev>
In-Reply-To: <481994@nixpkgs.nixlore.dev>
References: <481994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481994#issuecomment-3773888741
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Need to change the common-meson one too?

Can do, sure.

This does seem to cause `nixStatic` to have `withAWS = true` now, since it's cross. And static `nixVersions.nix_2_28` will also have it enabled. Let me do some test builds of those to make sure this doesn't break anything…
