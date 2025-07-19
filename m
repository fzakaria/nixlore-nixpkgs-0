From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haunt: adopt unmaintained package
Date: Sat, 19 Jul 2025 17:36:42 +0000
Message-ID: <426709.c3092473655@nixpkgs.nixlore.dev>
In-Reply-To: <426709@nixpkgs.nixlore.dev>
References: <426709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426709#issuecomment-3092473655
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Forgot to include this. I also tested the `updateScript` mechanism:

`nix-shell maintainers/scripts/update.nix --argstr skip-prompt true --argstr package haunt`
