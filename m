From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xs: init at 0.11.0
Date: Mon, 16 Feb 2026 23:27:11 +0000
Message-ID: <491073.c3910972919@nixpkgs.nixlore.dev>
In-Reply-To: <491073@nixpkgs.nixlore.dev>
References: <491073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491073#issuecomment-3910972919
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @matteo-pacini i think that should cover it! thank you for the ping.

As per the docs:

If you're adding yourself as a maintainer as part of another PR (in which you become a maintainer of a package, for example), make your change to `maintainer-list.nix` in a separate commit titled `maintainers: add <handle>`.

You're also adding yourself as maintainer to `xs` in that commit.

In your case, the change to maintainer-list.nix should be the first commit, while the second should be xs: init at 0.10.0 (where you add yourself as maintainer).
```
maintainers: add schlich  
xs: init at 0.10.0             # add yourself as maintainer here
```
