From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.temporalio: 1.18.2 -> 1.19.0
Date: Sat, 15 Nov 2025 18:53:12 +0000
Message-ID: <461933.c3536774287@nixpkgs.nixlore.dev>
In-Reply-To: <461933@nixpkgs.nixlore.dev>
References: <461933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461933#issuecomment-3536774287
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I look at the diff for this and only `pkgs/development/python-modules/temporalio/default.nix` is changed. This file is not in `pkgs/by-name`, so no bug. We don't support merge-bot on python packages, yet, we never did, so far.

In terms of where to report this, there is a `@NixOS/nixpkgs-ci` team that can be pinged or a Nixpkgs CI matrix channel to ask in as well.
