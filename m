From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] zotero: 7.0.30 -> 8.0.2, build from source
Date: Wed, 28 Jan 2026 20:01:06 +0000
Message-ID: <483099.r3718579177@nixpkgs.nixlore.dev>
In-Reply-To: <483099@nixpkgs.nixlore.dev>
References: <483099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483099#pullrequestreview-3718579177
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thank you for this! Builds and runs mostly fine for me.

Testing on my laptop (nixos-25.11 + Hyprland) I have the same issues as https://github.com/NixOS/nixpkgs/pull/483099#issuecomment-3811088473 (empty right-click menus, no text or buttons in the menu bar). With and without the [patch](https://github.com/NixOS/nixpkgs/pull/483099#issuecomment-3811573603) you sent.

I also have some small, mostly stylistic, suggestions for `package.nix`.
