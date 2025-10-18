From: "marienz" <marienz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages: don't set `preBuild` or `patches` to null
Date: Sat, 18 Oct 2025 07:15:52 +0000
Message-ID: <452898.c3417930140@nixpkgs.nixlore.dev>
In-Reply-To: <452898@nixpkgs.nixlore.dev>
References: <452898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452898#issuecomment-3417930140
X-GitHub-Login: marienz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I understand this came across in the context of [marienz/nix-doom-emacs-unstraightened](https://github.com/NixOS/nixpkgs/pull/marienz/nix-doom-emacs-unstraightened), where you have to custom-build many packages to fit Doom’s pins, right?

Right. I didn't want to call that out as an example because the rest of what I'm doing there is not exactly... reasonable (nixpkgs shouldn't have to support it). But as far as I know this specific thing (assuming that if attributes like `preBuild` or `patches` are present, they are of the right type to append to) is pretty common (it's used elsewhere in the same file I'm changing in this PR). So it seemed worth changing on this side.
