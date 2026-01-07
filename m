From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lla: 0.5.0 -> 0.5.3, fix build
Date: Wed, 07 Jan 2026 15:37:34 +0000
Message-ID: <477630.rc2668959834@nixpkgs.nixlore.dev>
In-Reply-To: <477630.patch.d22281361bfc@nixpkgs.nixlore.dev>
References: <477630@nixpkgs.nixlore.dev> <477630.patch.d22281361bfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477630#discussion_r2668959834
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/lla/package.nix b/pkgs/by-name/ll/lla/package.nix

Looks like the program wants `git` in a few places:
https://github.com/search?q=repo%3Achaqchase%2Flla+Command%3A%3Anew%28%22git%22%29&type=code
Also ripgrep:
https://github.com/chaqchase/lla/blob/main/lla/src/commands/search.rs#L69
