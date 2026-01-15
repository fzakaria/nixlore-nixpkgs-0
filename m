From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tarball: generate packages.json in nix
Date: Thu, 15 Jan 2026 02:20:12 +0000
Message-ID: <451424.c3752567034@nixpkgs.nixlore.dev>
In-Reply-To: <451424@nixpkgs.nixlore.dev>
References: <451424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451424#issuecomment-3752567034
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like this broke the parsing of repology ([repology/repology-updater#1565](https://github.com/repology/repology-updater/issues/1565)) as they expect `pname` and `version` to always to present.

The `@r-ryantm` bot uses repology as a source of information for package updates so now there is a significant amount of packages that it won't update while repology is broken.
