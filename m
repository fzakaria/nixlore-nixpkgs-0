From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] installFonts: move to pkgs/by-name
Date: Mon, 15 Jun 2026 22:07:31 +0000
Message-ID: <532094.c4712862467@nixpkgs.nixlore.dev>
In-Reply-To: <532094@nixpkgs.nixlore.dev>
References: <532094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532094#issuecomment-4712862467
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are other hooks in pkgs/by-name: `breakpointHook`, `installShellFiles`, `versionCheckHook`, and some others.

In general, I favor moving as much stuff into by-name as possible, but I'm not sure if there's something hook-specific that counsels against that.
