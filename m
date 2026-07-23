From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocqide & rocqide-server packages
Date: Thu, 23 Jul 2026 23:07:51 +0000
Message-ID: <544993.r4768832686@nixpkgs.nixlore.dev>
In-Reply-To: <544993@nixpkgs.nixlore.dev>
References: <544993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544993#pullrequestreview-4768832686
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

You need to split this PR into two commits -- one to add rocqide-server, and another to add rocqide. Follow the git commit style for both (`rocqide-server: init at 9.1.1` or similar).

You should also consider adding yourself to the maintainer-list.nix, and listing yourself as maintainer for these packages. Doing so would be a third commit. See CONTRIBUTING.md for guidelines.

I'll need someone else to verify the build scripts since I'm not familiar with OCaml, but this builds and works on my machine.
