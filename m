From: "justanoobcoder" <justanoobcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jotty: init at 2.5.0
Date: Fri, 13 Nov 2026 02:33:09 +0000
Message-ID: <585998.c6842081597@nixpkgs.nixlore.dev>
In-Reply-To: <585998@nixpkgs.nixlore.dev>
References: <585998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585998#issuecomment-6842081597
X-GitHub-Login: justanoobcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@magicquark Thanks for the review and for testing it!

I've applied all of your suggestions:

- switched to `propagatedUserEnvPkgs = [ (placeholder "terminfo") ];` and dropped the manual `nix-support` lines from `postInstall`
- removed "Opinionated" from `meta.description`
- added `jotty` to `nixos/modules/config/terminfo.nix`, as a separate `nixos/terminfo: add jotty` commit

I also bumped the package to 2.2.0, which was released upstream recently.
