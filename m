From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/treefmt: remove K3s test exclusion from yamlfmt
Date: Fri, 12 Dec 2025 23:06:18 +0000
Message-ID: <469989.c3648452428@nixpkgs.nixlore.dev>
In-Reply-To: <469989@nixpkgs.nixlore.dev>
References: <469989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469989#issuecomment-3648452428
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIUC all changes to the `ci/` and `.github/` trees are always backported.[^1] What was the reasoning behind removing the backport label here?

[^1]: partly to keep things in sync, partly to avoid merge conflicts when backporting other CI changes.
