From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nglview: fix build
Date: Wed, 01 Apr 2026 10:11:09 +0000
Message-ID: <502634.c4169000007@nixpkgs.nixlore.dev>
In-Reply-To: <502634@nixpkgs.nixlore.dev>
References: <502634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502634#issuecomment-4169000007
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Guelakais thanks for digging into the problem. Do you want to open a separate PR with a build from source, or do you think fetchPypi may be more pragmatic here? Given the problems with the packages.json file, is it worth it to build it from source? While building from source is the preferred solution, it also has a tradeoff in terms of maintainability.

I think at the current state of `nglview` a `fetchFromPypi` seems forgivable.
