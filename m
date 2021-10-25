From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: rename fetchzip -> fetchArchive
Date: Mon, 25 Oct 2021 09:06:28 +0000
Message-ID: <142204.c950695876@nixpkgs.nixlore.dev>
In-Reply-To: <142204@nixpkgs.nixlore.dev>
References: <142204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142204#issuecomment-950695876
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also neither the commit message nor the PR title matches CONTRIBUTING.md

I'm sorry for that & fixed

Things done:
  - As most attributes in nixpkgs are camel cased, I now changed `fetcharchive` to `fetchArchive`
  - Renamed all occurrences of `fetchzip` to `fetchArchive`
  - add an alias in `aliases.nix` for `fetchzip`
