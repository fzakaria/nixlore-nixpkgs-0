From: "savedra1" <savedra1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clipse: v1.1.0 -> v1.2.0
Date: Sun, 28 Dec 2025 16:06:23 +0000
Message-ID: <474401.c3694853347@nixpkgs.nixlore.dev>
In-Reply-To: <474401@nixpkgs.nixlore.dev>
References: <474401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474401#issuecomment-3694853347
X-GitHub-Login: savedra1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. Options can be placed in inputs, such as enableWayland, enableX11, and add appropriate asserts. This way it is exposed and overridable. After the change you can add overrides to all-packages.nix to let them build like different packages.

Hi @Aleksanaa, Didn't think of that, I'll rebase. 

On point 2, how does the commit message not meet the convention? Would this be a refactor as well as version upgrade? That does not seem clear from the docs you linked. 

Thank you
