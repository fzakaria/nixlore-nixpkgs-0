From: "chrisportela" <chrisportela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openclaw: init at 2026.2.26
Date: Mon, 23 Mar 2026 18:37:15 +0000
Message-ID: <485407.rc2976865785@nixpkgs.nixlore.dev>
In-Reply-To: <485407.rc2973094093@nixpkgs.nixlore.dev>
References: <485407@nixpkgs.nixlore.dev> <485407.rc2973094093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485407#discussion_r2976865785
X-GitHub-Login: chrisportela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rolldown/package.nix b/pkgs/by-name/ro/rolldown/package.nix

That's what I also asked myself when the build started breaking and I had to [file an issue with openclaw that has gotten zero response](https://github.com/openclaw/openclaw/issues/26871).

They changed how a key part of their build process gets `rolldown` by simply looking in the env PATH and running `pnpm dlx` if they didn't find it. Originally it was in their `package.json`.

Adding it like this felt like the best way to solve the problem.
