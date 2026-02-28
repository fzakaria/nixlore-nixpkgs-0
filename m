From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musl: move env variables into env for structuredAttrs
Date: Sat, 28 Feb 2026 14:00:08 +0000
Message-ID: <492198.c3977205481@nixpkgs.nixlore.dev>
In-Reply-To: <492198@nixpkgs.nixlore.dev>
References: <492198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492198#issuecomment-3977205481
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure how nixpkgs-review treats this, but running it did (successfully) rebuild packages up to `bash-interactive`.
As another smoke test: `nix-build -A pkgsMusl.hello` works.
