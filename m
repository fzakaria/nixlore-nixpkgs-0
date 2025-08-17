From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchFromRadicle: init
Date: Sun, 17 Aug 2025 19:39:23 +0000
Message-ID: <434360.c3194608343@nixpkgs.nixlore.dev>
In-Reply-To: <434360@nixpkgs.nixlore.dev>
References: <434360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434360#issuecomment-3194608343
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have implemented something similar before, just for reference: https://github.com/radicle-nix/radicle-nix/blob/main/pkg/fetchFromRadicleBridge/package.nix

Fetching via `radicle-httpd` as is done here isn't a true `fetchFromRadicle` in my opinion. That's why I called it "bridge".

What would deserve the name `fetchFromRadicle` IMO is something like this: https://github.com/radicle-nix/radicle-nix/blob/main/pkg/fetchFromRadicle/package.nix
