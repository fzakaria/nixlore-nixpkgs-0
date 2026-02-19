From: "angelodlfrtr" <angelodlfrtr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swagger-typescript-api: 13.2.16 -> 13.2.18
Date: Thu, 19 Feb 2026 15:13:07 +0000
Message-ID: <492027.c3927902336@nixpkgs.nixlore.dev>
In-Reply-To: <492027@nixpkgs.nixlore.dev>
References: <492027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492027#issuecomment-3927902336
X-GitHub-Login: angelodlfrtr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The changes are related to modifications in the codebase.

The project has migrated from yarn to bun for nodejs dependency management. Since `buildBunModule` is not yet available (see https://github.com/NixOS/nixpkgs/issues/255890), dependencies must currently be fetched manually.

The only refactoring involved replacing `makeWrapper` with `makeBinaryWrapper`.

Does this require separate commits ?
