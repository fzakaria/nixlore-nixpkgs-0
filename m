From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: Optional package grouping
Date: Fri, 25 Sep 2026 08:57:59 +0000
Message-ID: <556446.c5829714506@nixpkgs.nixlore.dev>
In-Reply-To: <556446@nixpkgs.nixlore.dev>
References: <556446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/556446#issuecomment-5829714506
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates:

- There's a [PR](https://github.com/NixOS/nixpkgs/pull/559645)
- Suggestions for future improvements received so far at NixCon 2026 ❤️ and elsewhere:
   - Ways to _add_ categories:
      - [Script to get pre-`by-name` directory of packages.](https://gist.github.com/tomodachi94/2a665cba22269f1ef5bc88b606ca0a20)
      - Use tree-sitter or other scripting to get existing categories ("tags") from Debian package metadata.
      - Get categories from `src` metadata such as `.desktop` files.
   - Ways to _use_ categories:
      - Populate `.desktop` file categories from `meta.categories`.
      - Implement category search in search.nixos.org
