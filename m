From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages / aggregateModules: Minor improvements post-module-signing
Date: Thu, 22 Oct 2026 07:58:05 +0000
Message-ID: <577219.c6335766723@nixpkgs.nixlore.dev>
In-Reply-To: <577219@nixpkgs.nixlore.dev>
References: <577219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577219#issuecomment-6335766723
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This only really ends up fixing a few modules:

- `fanout`
- `mstflint_access`
- `trelay`
- `vm-tools`
- `zenergy`

There's still a couple dozen or so others that fail because they don't install using the kernel make rules.
