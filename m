From: "gravndal" <gravndal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] programs.fish: default useBabelfish to true
Date: Thu, 08 Jan 2026 12:43:55 +0000
Message-ID: <477302.c3723711188@nixpkgs.nixlore.dev>
In-Reply-To: <477302@nixpkgs.nixlore.dev>
References: <477302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477302#issuecomment-3723711188
X-GitHub-Login: gravndal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a small note:

Commit titles should start with `nixos/<module name>` when changing nixos modules, see https://github.com/NixOS/nixpkgs/blob/master/nixos/README.md#commit-conventions.

> running `not contains -- "$environment" $before` for every environment variable

The latest release of foreign-env in nixos unstable doesn't do this, though it is still comparatively slow shelling out to bash and whatnot, and the commit message should probably reflect this.

---

Anyway, that being said, I've been using babelfish on most systems for a while now as paying the translation cost at build time makes a lot of sense, and it works pretty well IME.
