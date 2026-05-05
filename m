From: "xieve" <xieve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] nixos/kopia: init module
Date: Tue, 05 May 2026 17:41:32 +0000
Message-ID: <494870.c4381629086@nixpkgs.nixlore.dev>
In-Reply-To: <494870@nixpkgs.nixlore.dev>
References: <494870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494870#issuecomment-4381629086
X-GitHub-Login: xieve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Leaving this here in case it might help:
https://gitlab.com/xieve/dotfiles/-/blob/master/nixos/modules/kopia.nix

This is my half-baked implementation of a Kopia module. One thing it does that this PR doesn't, is avoiding to put secrets into environment variables. If that is important or not, I don't really know.
