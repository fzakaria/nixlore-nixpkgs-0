From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] supersonic: Pass migrated_fynedo tag to go build
Date: Sun, 23 Nov 2025 01:01:32 +0000
Message-ID: <459911.c3567265200@nixpkgs.nixlore.dev>
In-Reply-To: <459911@nixpkgs.nixlore.dev>
References: <459911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459911#issuecomment-3567265200
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Alternatively, if it is possible for the package to invoke `make build` as a build command instead of directly invoking go build, the Makefile upstream will always have the most up-to-date and appropriate build command.

No, not really. Nix usually has its wrappers around the standard build tools for languages like go or rust.
