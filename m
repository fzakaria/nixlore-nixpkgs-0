From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add commitlint/prompt-cli to nodePackages
Date: Mon, 21 Jul 2025 05:04:56 +0000
Message-ID: <427014.r3036527460@nixpkgs.nixlore.dev>
In-Reply-To: <427014@nixpkgs.nixlore.dev>
References: <427014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427014#pullrequestreview-3036527460
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

It's not yet in docs, but `nodePackages` should not be populated anymore: https://github.com/NixOS/nixpkgs/pull/425377

Consider moving to `pkgs/by-name` (and read the docs on commit conventions)
