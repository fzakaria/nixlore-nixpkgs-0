From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Move all stdenv lookups out of mkDerivation
Date: Fri, 22 Aug 2025 16:01:05 +0000
Message-ID: <431756.r3145011873@nixpkgs.nixlore.dev>
In-Reply-To: <431756@nixpkgs.nixlore.dev>
References: <431756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431756#pullrequestreview-3145011873
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I still want the `system` thing changed the way I outline in this review, but I won't block the PR on that preference.

Strongly suspect that the change to use `if ... then ... else ...` instead of `optional*` will be net positive in this file.

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
