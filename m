From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] or-tools: fix python installation in sandbox
Date: Mon, 26 Jan 2026 23:09:25 +0000
Message-ID: <483150.c3802191110@nixpkgs.nixlore.dev>
In-Reply-To: <483150@nixpkgs.nixlore.dev>
References: <483150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483150#issuecomment-3802191110
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Let’s remove `--no-deps`. Contrary to your comment, it doesn’t enforce usage of Nix-managed dependencies at all; instead, it silently allows the package to install even if the dependency is missing. If we forget to list a Python dependency, we’d much rather get an error than silently allow a broken derivation to be built.

Done.
