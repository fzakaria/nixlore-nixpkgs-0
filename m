From: "chrisportela" <chrisportela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openclaw: init at 2026.2.26
Date: Mon, 23 Mar 2026 20:00:17 +0000
Message-ID: <485407.rc2977279128@nixpkgs.nixlore.dev>
In-Reply-To: <485407.rc2973094093@nixpkgs.nixlore.dev>
References: <485407@nixpkgs.nixlore.dev> <485407.rc2973094093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485407#discussion_r2977279128
X-GitHub-Login: chrisportela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rolldown/package.nix b/pkgs/by-name/ro/rolldown/package.nix

Oh I forgot I added that. It was originally part of the openclaw package in a `let ... in` block, but since there wasn't anything specific about it I moved it into its own package.

I agree that should be changed.
