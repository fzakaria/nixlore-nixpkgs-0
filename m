From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.azure-multiapi-storage: fix import check
Date: Tue, 26 Aug 2025 11:09:45 +0000
Message-ID: <437062.c3223715915@nixpkgs.nixlore.dev>
In-Reply-To: <437062@nixpkgs.nixlore.dev>
References: <437062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437062#issuecomment-3223715915
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ❌ 3 packages failed to build:
> * azure-cli
> * azure-cli.dist

> AttributeError: Attribute managed_clusters does not exist.

not sure where that comes from, looks like it is not caused by this change. I tried to pin the mutiapi-storage version used by azure-cli but it didn't help.
