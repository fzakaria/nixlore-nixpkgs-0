From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixfmt-tree: fails to format outside of the nix store
Date: Mon, 22 Dec 2025 22:46:38 +0000
Message-ID: <473366.c3684447197@nixpkgs.nixlore.dev>
In-Reply-To: <473366@nixpkgs.nixlore.dev>
References: <473366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473366#issuecomment-3684447197
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you within a git repo while running treefmt? One limitation of treefmt is that it needs to be able to find the "root" of the project. As `nixfmt-tree` is a simplified installation, it assumes it can ask `git` for the repository's root.
