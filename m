From: "GiggleSquid" <GiggleSquid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mhalo: init at 0-unstable-2024-09-14
Date: Tue, 19 May 2026 14:56:39 +0000
Message-ID: <521851.r4320156248@nixpkgs.nixlore.dev>
In-Reply-To: <521851@nixpkgs.nixlore.dev>
References: <521851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521851#pullrequestreview-4320156248
X-GitHub-Login: GiggleSquid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Could you squash the init and structuredAttrs commits?

Normally the separate pr for the maintainer commit is unnecessary as this pr already has the same commit (package inits and taking over a package can include adding yourself to the maintainers list).

Ofc your other python pr has the maintainer commit too, so in this situation with two new packages I'd prefer to have the maintainer pr and drop the maintainer commits from this and the python pr
