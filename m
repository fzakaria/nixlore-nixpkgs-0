From: "clhodapp" <clhodapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libbluray: 1.3.4 -> 1.4.0
Date: Sun, 26 Oct 2025 03:58:20 +0000
Message-ID: <455710.c3447990813@nixpkgs.nixlore.dev>
In-Reply-To: <455710@nixpkgs.nixlore.dev>
References: <455710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455710#issuecomment-3447990813
X-GitHub-Login: clhodapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would appear that I need to restructure this change to avoid running afoul of the latest package linting rules. It might take some effort to find a way to meet all of the linting rules, while introducing a new variant, while not retreating from keeping libbluray in the `by-name` tree.
